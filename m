From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build Telegram on unstable
Date: Thu, 18 Jan 2018 14:59:48 +0000
Message-ID: <34010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34010
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Telegram does not build on unstable:
```

[  1%] Building CXX object CMakeFiles/codegen_lang.dir/tmp/nix-build-telegram-desktop-1.1.23.drv-0/tdesktop/Telegram/SourceFiles/codegen/common/basic_tokenized_file.o
[  1%] Building CXX object CMakeFiles/codegen_lang.dir/tmp/nix-build-telegram-desktop-1.1.23.drv-0/tdesktop/Telegram/SourceFiles/codegen/common/checked_utf8_string.o
[  1%] Building CXX object CMakeFiles/codegen_lang.dir/tmp/nix-build-telegram-desktop-1.1.23.drv-0/tdesktop/Telegram/SourceFiles/codegen/common/clean_file.o
[  1%] Building CXX object CMakeFiles/codegen_lang.dir/tmp/nix-build-telegram-desktop-1.1.23.drv-0/tdesktop/Telegram/SourceFiles/codegen/common/cpp_file.o
[  2%] Building CXX object CMakeFiles/codegen_lang.dir/tmp/nix-build-telegram-desktop-1.1.23.drv-0/tdesktop/Telegram/SourceFiles/codegen/common/logging.o
[  2%] Building CXX object CMakeFiles/codegen_lang.dir/tmp/nix-build-telegram-desktop-1.1.23.drv-0/tdesktop/Telegram/SourceFiles/codegen/lang/generator.o
In file included from /tmp/nix-build-telegram-desktop-1.1.23.drv-0/tdesktop/out/Release/../../Telegram/SourceFiles/codegen/lang/generator.h:30:0,
                 from /tmp/nix-build-telegram-desktop-1.1.23.drv-0/tdesktop/Telegram/SourceFiles/codegen/lang/generator.cpp:21:
/tmp/nix-build-telegram-desktop-1.1.23.drv-0/tdesktop/out/Release/../../Telegram/SourceFiles/codegen/lang/parsed_file.h:27:18: fatal error: QImage: No such file or directory
 #include <QImage>
                  ^
compilation terminated.
make[2]: *** [CMakeFiles/codegen_lang.dir/build.make:183: CMakeFiles/codegen_lang.dir/tmp/nix-build-telegram-desktop-1.1.23.drv-0/tdesktop/Telegram/SourceFiles/codegen/lang/generator.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:409: CMakeFiles/codegen_lang.dir/all] Error 2
make: *** [Makefile:84: all] Error 2
```
### Steps to reproduce

Install `telegram` on latest unstable.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.12, NixOS, 18.03pre124947.33a4de2941d (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre125750.a6dca042722"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34010
