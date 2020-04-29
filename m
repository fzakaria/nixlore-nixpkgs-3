From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.03] skypeforlinux: 8.58.0.93 -> 8.59.0.77
Date: Wed, 29 Apr 2020 22:57:53 +0000
Message-ID: <86354.r403097394@nixpkgs.nixlore.dev>
In-Reply-To: <86354@nixpkgs.nixlore.dev>
References: <86354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86354#pullrequestreview-403097394
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can be merged.

Urls and sha same as the `master` version so still alright.

Tested build and execution of the app. Video stream still ok in settings and made a successfull test call.

Here's my (truncated) output:

```bash
$ gh pr checkout 86354
remote: Enumerating objects: 101, done.
remote: Counting objects: 100% (101/101), done.
remote: Total 216 (delta 101), reused 101 (delta 101), pack-reused 115
Receiving objects: 100% (216/216), 125.39 KiB | 7.84 MiB/s, done.
Resolving deltas: 100% (154/154), completed with 66 local objects.
From https://github.com/NixOS/nixpkgs
 * [new ref]                 refs/pull/86354/head -> 20.03-skypeforlinux
Switched to branch '20.03-skypeforlinux'


$ nix-shell -I nixpkgs=. -p skypeforlinux
these derivations will be built:
  /nix/store/mws1hz6j82kr4nfi2mbdfslh2yv9k3is-skypeforlinux-8.59.0.77.drv
these paths will be fetched (135.53 MiB download, 644.33 MiB unpacked):
# ..
building '/nix/store/mws1hz6j82kr4nfi2mbdfslh2yv9k3is-skypeforlinux-8.59.0.77.drv'...
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
glibPreInstallPhase
installing
'/nix/store/5h0z8bpyarvv5nkh4wbqi5040ksb4avw-skypeforlinux-8.59.0.77/usr/bin' -> '/nix/store/5h0z8bpyarvv5nkh4wbqi5040ksb4avw-skypeforlinux-8.59.0.77/bin'
'/nix/store/5h0z8bpyarvv5nkh4wbqi5040ksb4avw-skypeforlinux-8.59.0.77/usr/bin/skypeforlinux' -> '/nix/store/5h0z8bpyarvv5nkh4wbqi5040ksb4avw-skypeforlinux-8.59.0.77/bin/skypeforlinux'
# ..
'/nix/store/5h0z8bpyarvv5nkh4wbqi5040ksb4avw-skypeforlinux-8.59.0.77/usr/share/skypeforlinux/swiftshader/libvk_swiftshader.so' -> '/nix/store/5h0z8bpyarvv5nkh4wbqi5040ksb4avw-skypeforlinux-8.59.0.77/share/skypeforlinux/swiftshader/libvk_swiftshader.so'
glibPreFixupPhase
gappsWrapperArgsHook
post-installation fixup
Wrapping link: '/nix/store/5h0z8bpyarvv5nkh4wbqi5040ksb4avw-skypeforlinux-8.59.0.77/bin/skypeforlinux'
shrinking RPATHs of ELF executables and libraries in /nix/store/5h0z8bpyarvv5nkh4wbqi5040ksb4avw-skypeforlinux-8.59.0.77
# ..
shrinking /nix/store/5h0z8bpyarvv5nkh4wbqi5040ksb4avw-skypeforlinux-8.59.0.77/share/skypeforlinux/chrome-sandbox
rewriting symlink /nix/store/5h0z8bpyarvv5nkh4wbqi5040ksb4avw-skypeforlinux-8.59.0.77/bin/.skypeforlinux-wrapped to be relative to /nix/store/5h0z8bpyarvv5nkh4wbqi5040ksb4avw-skypeforlinux-8.59.0.77
strip is /nix/store/nyhj00w339gk2gaj3faz70gjrnbmam8v-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5h0z8bpyarvv5nkh4wbqi5040ksb4avw-skypeforlinux-8.59.0.77/bin
patching script interpreter paths in /nix/store/5h0z8bpyarvv5nkh4wbqi5040ksb4avw-skypeforlinux-8.59.0.77
checking for references to /build/ in /nix/store/5h0z8bpyarvv5nkh4wbqi5040ksb4avw-skypeforlinux-8.59.0.77...
not an ELF executable
not an ELF executable
warning: working around a Linux kernel bug by creating a hole of 729088 bytes in ‘/nix/store/5h0z8bpyarvv5nkh4wbqi5040ksb4avw-skypeforlinux-8.59.0.77/share/skypeforlinux/skypeforlinux’
cannot find section .interp
# ..
cannot find section .interp

$ which skypeforlinux 
/nix/store/5h0z8bpyarvv5nkh4wbqi5040ksb4avw-skypeforlinux-8.59.0.77/bin/skypeforlinux

$ skypeforlinux 
Fontconfig warning: "/etc/fonts/fonts.conf", line 86: unknown element "blank"
(electron) 'setZoomLevel function' is deprecated and will be removed. Please use 'zoomLevel property' instead.
(electron) 'getZoomLevel function' is deprecated and will be removed. Please use 'zoomLevel property' instead.
(electron) 'setBadgeCount function' is deprecated and will be removed. Please use 'badgeCount property' instead.
ioctl failed for wlan0, errno = 19 (No such device)
ioctl failed for wlp2s0, errno = 19 (No such device)
ioctl failed for wlp3s0, errno = 19 (No such device)
^C^C
```

Reviewed-by: jraygauthier <jraygauthier@users.noreply.github.com>
