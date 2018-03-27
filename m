From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parted: add missing fnctl include, fix w/musl
Date: Tue, 27 Mar 2018 20:25:49 +0000
Message-ID: <37933.c376663184@nixpkgs.nixlore.dev>
In-Reply-To: <37933@nixpkgs.nixlore.dev>
References: <37933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37933#issuecomment-376663184
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37933&attempt_id=c5719d9c-4cba-46a2-b748-140fd64bbf9e)

Attempted: parted

Partial log (click to expand)
```
[626/1461] Compiling C object 'systemd-rfkill@exe/src_rfkill_rfkill.c.o'.
[627/1461] Compiling C object 'systemd-localed@exe/src_locale_keymap-util.c.o'.
[628/1461] Compiling C object 'bootctl@exe/src_boot_bootctl.c.o'.
[629/1461] Compiling C object 'systemctl@exe/src_systemctl_systemctl.c.o'.
ninja: build stopped: subcommand failed.
builder for '/nix/store/nhsk0sjbx5cn02jprnbydc6ix5sxd1w0-systemd-238.drv' failed with exit code 1
cannot build derivation '/nix/store/fy9jx9fyxil3p6cjnwsh5slvg6ik2qwd-util-linux-2.31.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vhw815lccdj83igkvb13m383idkaw30f-lvm2-2.02.177.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0plra9p8d9ihdnly027s6bps005c8pfy-parted-3.2.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0plra9p8d9ihdnly027s6bps005c8pfy-parted-3.2.drv' failed
```
