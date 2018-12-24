From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam-hardware: fix uinput udev rule
Date: Mon, 24 Dec 2018 05:52:53 +0000
Message-ID: <50901.c449689515@nixpkgs.nixlore.dev>
In-Reply-To: <50901@nixpkgs.nixlore.dev>
References: <50901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50901#issuecomment-449689515
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I have confirmed this udev setting works.~~

I was trying to use a PS3 controller with steam (to play a windows-only game with Proton) and it wasn't working because steam couldn't read /dev/uinput.

After adding this udev rule, ~~it started working~~.

~~+1 from me for merging this in~~.

---------------------------------------------------------------------------------

*edit*: oops, looks like I spoke too soon.  With the udev rule proposed in this PR, a windows-only game with Proton (Overcooked) is only able to see *one* controller, not multiple controllers.

I still end up getting these messages in `steam`'s stdout:

```
Couldn't initialize virtual gamepad: Couldn't open /dev/uinput for writing
```

This is strange, since my user should have permission to write to `/dev/uinput`:

```
$ getfacl /dev/uinput 
getfacl: Removing leading '/' from absolute path names
# file: dev/uinput
# owner: root
# group: root
user::rw-
user:illabout:rw-               #effective:---
group::---
mask::---
other::---
```

Maybe this is caused from the chroot environment steam is running in (actually I haven't looked into this at all, so I don't really know what I'm talking about here)?

If I manually run `chmod o+rw /dev/uinput`, then Overcooked can see both controllers I have.

Also, what is strange is that `steam` itself can see all my controllers, it is just Overcooked that is not able to.

As a work-around, I'm using the following setting:

```nix
services.udev.extraRules = ''
  KERNEL=="uinput", SUBSYSTEM=="misc", TAG+="uaccess", OPTIONS+="static_node=uinput", GROUP="input", MODE="0660"
'';
```

This sets `/dev/uinput` to have a group of `input` and be readable/writable by this group.  This appears to work.  With this udev rule, I'm able to use multiple controllers in a game using Proton.
