From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Starting display-manager.service of graphical installer causes soft-lock
Date: Tue, 05 Feb 2019 07:07:52 +0000
Message-ID: <55255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55255
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Attempting to start the display manager of the graphical installer
`systemctl start display-manager.service`
results in basically a soft-lock until I ssh into the machine, stop the service and wait for it to timeout or force the machine to shut down. Text-mode works fine and graphics work with the already installed Ubuntu, but I figured I would report it anyway..

System is a vanilla HP ProDesk 600 G2. The major oddity in the setup would be the two monitors connected to the integrated graphics as well as the GeForce GT 730. (both have only 1 video port)

[Here is the journal's log, reduced to when the service was started and stopped.](https://github.com/NixOS/nixpkgs/files/2831065/graphical_fail.log)
And here is the last error that appears relevant, starting at line 1861:

> Feb 05 06:25:43 nixos display-manager[1429]: (II) AIGLX: Screen 0 is not DRI2 capable
> Feb 05 06:25:43 nixos display-manager[1429]: (EE) AIGLX: reverting to software rendering
> Feb 05 06:25:44 nixos display-manager[1429]: (II) IGLX: enabled GLX_MESA_copy_sub_buffer
> Feb 05 06:25:44 nixos display-manager[1429]: (II) IGLX: Loaded and initialized swrast
> Feb 05 06:25:44 nixos display-manager[1429]: (II) GLX: Initialized DRISWRAST GL provider for screen 0
> Feb 05 06:25:44 nixos display-manager[1429]: (EE)
> Feb 05 06:25:44 nixos display-manager[1429]: (EE) Backtrace:
> Feb 05 06:25:44 nixos display-manager[1429]: (EE) 0: /nix/store/myv69p290smyhi8lk5p6lp9hdy0ghjbx-xorg-server-1.19.6/bin/X (OsSigHandler+0x29) [0x59e619]
> Feb 05 06:25:44 nixos display-manager[1429]: (EE) 1: /nix/store/7gx4kiv5m0i7d7qkixq2cwzbr10lvxwc-glibc-2.27/lib/libpthread.so.0 (funlockfile+0x50) [0x7f673cf82f5f]
> Feb 05 06:25:44 nixos display-manager[1429]: (EE) 2: /nix/store/myv69p290smyhi8lk5p6lp9hdy0ghjbx-xorg-server-1.19.6/bin/X (RRSetChanged+0x4c) [0x4f72cc]
> Feb 05 06:25:44 nixos display-manager[1429]: (EE) 3: /nix/store/myv69p290smyhi8lk5p6lp9hdy0ghjbx-xorg-server-1.19.6/bin/X (RRScreenSetSizeRange+0x5f) [0x4fbd5f]
> Feb 05 06:25:44 nixos display-manager[1429]: (EE) 4: /nix/store/myv69p290smyhi8lk5p6lp9hdy0ghjbx-xorg-server-1.19.6/bin/X (xf86RandR12CreateScreenResources+0x2d2) [0x4b9e32]
> Feb 05 06:25:44 nixos display-manager[1429]: (EE) 5: /nix/store/myv69p290smyhi8lk5p6lp9hdy0ghjbx-xorg-server-1.19.6/bin/X (xf86CrtcCreateScreenResources+0x40) [0x4acec0]
> Feb 05 06:25:44 nixos display-manager[1429]: (EE) 6: /nix/store/myv69p290smyhi8lk5p6lp9hdy0ghjbx-xorg-server-1.19.6/bin/X (dix_main+0x221) [0x43d911]
> Feb 05 06:25:44 nixos display-manager[1429]: (EE) 7: /nix/store/7gx4kiv5m0i7d7qkixq2cwzbr10lvxwc-glibc-2.27/lib/libc.so.6 (__libc_start_main+0xee) [0x7f673c133b8e]
> Feb 05 06:25:44 nixos display-manager[1429]: (EE) 8: /nix/store/myv69p290smyhi8lk5p6lp9hdy0ghjbx-xorg-server-1.19.6/bin/X (_start+0x2a) [0x4277ea]
> Feb 05 06:25:44 nixos display-manager[1429]: (EE)
> Feb 05 06:25:44 nixos display-manager[1429]: (EE) Segmentation fault at address 0xb8
> Feb 05 06:25:44 nixos display-manager[1429]: (EE)
> Feb 05 06:25:44 nixos display-manager[1429]: Fatal server error:
> Feb 05 06:25:44 nixos display-manager[1429]: (EE) Caught signal 11 (Segmentation fault). Server aborting


### Steps to reproduce
1. get graphical installer iso
2. boot it
3. `systemctl start display-manager.service`

On my system, I then observe that it gets stuck on a black screen with the cursor stuck at the top. periodically, it will drop me back to the shell only to immediately go back to the black screen.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.97, NixOS, 18.09.2098.d4a1e8975a6 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2098.d4a1e8975a6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55255
