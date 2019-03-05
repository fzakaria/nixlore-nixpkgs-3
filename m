From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [18.09] X-Server fails to start since latest update
Date: Tue, 05 Mar 2019 19:26:12 +0000
Message-ID: <56904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56904
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I cannot start my X server since the latest stable channel update.

The channel was forwarded: 235487585ed to 4c0be408155.
All relevant updates _I_ see are kernel updates (I'm running 4.14 LTS kernel). But maybe I'm missing something.

The journal tells me:

```
[...]
Mär 04 07:32:46 terry display-manager[1281]: (II) No input driver specified, ignoring this device.
Mär 04 07:32:46 terry display-manager[1281]: (II) This device may have been added with another device file.
Mär 04 07:32:46 terry display-manager[1281]: (II) config/udev: Adding input device (unnamed) (/dev/tty8)
Mär 04 07:32:46 terry display-manager[1281]: (II) No input driver specified, ignoring this device.
Mär 04 07:32:46 terry display-manager[1281]: (II) This device may have been added with another device file.
Mär 04 07:32:46 terry display-manager[1281]: (II) config/udev: Adding input device (unnamed) (/dev/tty9)
Mär 04 07:32:46 terry display-manager[1281]: (II) No input driver specified, ignoring this device.
Mär 04 07:32:46 terry display-manager[1281]: (II) This device may have been added with another device file.
[...]
```

### Steps to reproduce

Not sure.

(Edit: Running a ThinkPad X220 here, maybe someone can reproduce with this information alone)

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.104, NixOS, 18.09.2292.4c0be408155 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2292.4c0be408155"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

More information can be provided, of course.

## Pinging

Pinging stable channel maintainers and kernel guys here.

@NeQuissimus updated the 4.14 kernel in this cycle.
Other kernel people: @dezgeg @FRidh (just taking randomly two instead of pinging all of you).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56904
