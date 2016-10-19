From: "forficate" <forficate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: WeeChat fails to build on OS X
Date: Wed, 19 Oct 2016 13:04:17 +0000
Message-ID: <19684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19684
X-GitHub-Login: forficate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

WeeChat fails to build on OS X with the below error

```
[ 43%] Building C object src/plugins/irc/CMakeFiles/irc.dir/irc-server.o
[ 44%] Building C object src/plugins/irc/CMakeFiles/irc.dir/irc-upgrade.o
[ 44%] Linking C shared module irc.so
Undefined symbols for architecture x86_64:
  "_res_9_init", referenced from:
      _irc_server_xfer_send_ready_cb in irc-server.o
ld: symbol(s) not found for architecture x86_64
clang-3.7: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [src/plugins/irc/CMakeFiles/irc.dir/build.make:694: src/plugins/irc/irc.so] Error 1
make[1]: *** [CMakeFiles/Makefile2:703: src/plugins/irc/CMakeFiles/irc.dir/all] Error 2
make: *** [Makefile:150: all] Error 2
builder for ‘/nix/store/3nirbm7p4c8sdfx2k0171hkbrddhi9r0-weechat-1.6.drv’ failed with exit code 2
error: build of ‘/nix/store/3nirbm7p4c8sdfx2k0171hkbrddhi9r0-weechat-1.6.drv’ failed
```
### Steps to reproduce

```
nix-env -i weechat
```
## Technical details
- System: macOS Sierra
- Nix version: 1.11.4
- Nixpkgs version: 17.03pre93141.e3deccc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19684
