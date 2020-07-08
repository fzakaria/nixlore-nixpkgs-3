From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libinput binaries are non-functional (missing python/evdev?)
Date: Wed, 08 Jul 2020 14:34:18 +0000
Message-ID: <48252.c655558727@nixpkgs.nixlore.dev>
In-Reply-To: <48252@nixpkgs.nixlore.dev>
References: <48252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48252#issuecomment-655558727
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting option, thanks!

But it's not really what I was asking for, it's more like, imagine that I see that one program/library used by some packages are missing (like here), is there a way to automatically add the program/libraries into the `PATH`/`LD_LIBRARY` variables open in the current `nix-shell`, so that all the program I use automatically have access to that library? For example here I tried to solve the problem with:

```
nix-shell -p libinput -p libevdev -p python3 "python3.withPackages(ps: with ps; [libevdev])"
```

but I guess that the `libinput` program has a wrapper script that removes the `libevdev` library, and makes it unaccessible to `libinput`.
