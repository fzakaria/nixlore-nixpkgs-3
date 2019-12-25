From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: weechat fails to build on macOS
Date: Wed, 25 Dec 2019 04:19:35 +0000
Message-ID: <76483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76483
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`weechat` fails to build on macOS 10.15 and `nix-unstable` channel. I'm also using `nix-darwin` to mange my system. Please see _Additional context_.

At first I didn't make any changes to the package, and just added `weechat` to `environment.systemPackages`, I got the following error message:
```
clang-7: warning: -lresolv: 'linker' input unused [-Wunused-command-line-argument]
[ 47%] Building C object src/plugins/trigger/CMakeFiles/trigger.dir/trigger-config.c.o
[ 48%] Building C object src/plugins/xfer/CMakeFiles/xfer.dir/xfer-config.c.o
[ 48%] Building C object src/plugins/xfer/CMakeFiles/xfer.dir/xfer-dcc.c.o
clang-7: warning: -lresolv: 'linker' input unused [-Wunused-command-line-argument]
make[1]: *** [CMakeFiles/Makefile2:1572: src/plugins/tcl/CMakeFiles/tcl.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
clang-7: warning: -lresolv: 'linker' input unused [-Wunused-command-line-argument]
[ 48%] Building C object src/plugins/xfer/CMakeFiles/xfer.dir/xfer-file.c.o
clang-7: warning: -lresolv: 'linker' input unused [-Wunused-command-line-argument]
clang-7: warning: -lresolv: 'linker' input unused [-Wunused-command-line-argument]
[ 50%] Building C object src/plugins/irc/CMakeFiles/irc.dir/irc-upgrade.c.o
[ 50%] Linking C shared module guile.so
[ 50%] Linking C shared module trigger.so
clang-7: warning: -lresolv: 'linker' input unused [-Wunused-command-line-argument]
[ 51%] Building C object src/plugins/xfer/CMakeFiles/xfer.dir/xfer-info.c.o
[ 51%] Building C object src/plugins/xfer/CMakeFiles/xfer.dir/xfer-network.c.o
clang-7: warning: -lresolv: 'linker' input unused [-Wunused-command-line-argument]
clang-7: warning: -lresolv: 'linker' input unused [-Wunused-command-line-argument]
[ 51%] Built target guile
[ 51%] Built target trigger
[ 51%] Building C object src/plugins/xfer/CMakeFiles/xfer.dir/xfer-upgrade.c.o
clang-7: warning: -lresolv: 'linker' input unused [-Wunused-command-line-argument]
[ 51%] Linking C shared module irc.so
[ 52%] Linking C shared module xfer.so
[ 52%] Built target xfer
[ 52%] Built target irc
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/fms5sd1yc0g74ihbdfljh84xgpghmql0-weechat-2.7.drv' failed with exit code 2
cannot build derivation '/nix/store/8p9a8x2kgk5z4z687hdyc8i7i5zmminh-weechat-bin-env-2.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fahl7bxkcqlsli5q503qsd61zxqm4xzh-system-applications.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/a4zsj4y8ix36p9azwxvc4qnv372shlag-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vlijkl87lk2ykglpwks6r4d4i0f6spkd-darwin-system-20.03pre206455.826d61e5d96+darwin4.0000000.drv': 1 dependencies couldn't be built
```

I then tried to disable most of the plugins in my overlay:
```nix
weechat = super.weechat.override { configure = (ps: with ps;
  {
    python = true;
    tcl = false;
    ruby = false;
    guile = false;
    lua = false;
    perl = false;
  });
};
```

Then I got the following error:
```
[ 60%] Building C object src/gui/CMakeFiles/weechat_gui_common.dir/gui-line.c.o
clang-7: warning: -lresolv: 'linker' input unused [-Wunused-command-line-argument]
[ 60%] Building C object src/gui/CMakeFiles/weechat_gui_common.dir/gui-mouse.c.o
clang-7: warning: -lresolv: 'linker' input unused [-Wunused-command-line-argument]
[ 60%] Linking C static library libweechat_gui_curses_normal.a
[ 60%] Building C object src/gui/CMakeFiles/weechat_gui_common.dir/gui-nick.c.o
[ 60%] Building C object src/gui/CMakeFiles/weechat_gui_common.dir/gui-nicklist.c.o
[ 60%] Built target weechat_gui_curses_normal
[ 61%] Building C object src/gui/CMakeFiles/weechat_gui_common.dir/gui-window.c.o
clang-7: warning: -lresolv: 'linker' input unused [-Wunused-command-line-argument]
clang-7: warning: -lresolv: 'linker' input unused [-Wunused-command-line-argument]
clang-7: warning: -lresolv: 'linker' input unused [-Wunused-command-line-argument]
[ 61%] Linking C static library libweechat_gui_common.a
[ 61%] Built target weechat_gui_common
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/fms5sd1yc0g74ihbdfljh84xgpghmql0-weechat-2.7.drv' failed with exit code 2
cannot build derivation '/nix/store/8p9a8x2kgk5z4z687hdyc8i7i5zmminh-weechat-bin-env-2.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fahl7bxkcqlsli5q503qsd61zxqm4xzh-system-applications.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/a4zsj4y8ix36p9azwxvc4qnv372shlag-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vlijkl87lk2ykglpwks6r4d4i0f6spkd-darwin-system-20.03pre206455.826d61e5d96+darwin4.0000000.drv': 1 dependencies couldn't be built
error: build of '/nix/store/vlijkl87lk2ykglpwks6r4d4i0f6spkd-darwin-system-20.03pre206455.826d61e5d96+darwin4.0000000.drv' failed
```

**To Reproduce**
Steps to reproduce the behavior:
1. `darwin-build switch`

**Expected behavior**
Build should be successful.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
I'm using `clang` on macOS.

My system configuration is available at: https://github.com/capsensitive/nix-config

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.2.0, macOS 10.15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(syp): `"darwin, nixpkgs-20.03pre205792.fb1bc1b891f"`
 - channels(root): `"nixpkgs-20.03pre206455.826d61e5d96"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76483
