From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.xkbcommon template haskell phase is failing
Date: Sat, 29 Jun 2019 22:00:54 +0000
Message-ID: <63933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63933
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
No uhc found
building
Preprocessing library for xkbcommon-0.0.3..
Building library for xkbcommon-0.0.3..
[ 1 of 13] Compiling Text.XkbCommon.InternalTypes ( dist/build/Text/XkbCommon/InternalTypes.hs, dist/build/Text/XkbCommon/InternalTypes.o )
[ 2 of 13] Compiling Text.XkbCommon.Context ( dist/build/Text/XkbCommon/Context.hs, dist/build/Text/XkbCommon/Context.o )
Warning: Can't find file "sys/time.h" in directories
        /nix/store/gcfdxwj20x5lni3y66jbg9w59h394df4-linux-headers-4.19.16/include/linux
        .
  Asked for by: /nix/store/gcfdxwj20x5lni3y66jbg9w59h394df4-linux-headers-4.19.16/include/linux/input.h  at line 13 col 1
Warning: Can't find file "sys/ioctl.h" in directories
        /nix/store/gcfdxwj20x5lni3y66jbg9w59h394df4-linux-headers-4.19.16/include/linux
        .
  Asked for by: /nix/store/gcfdxwj20x5lni3y66jbg9w59h394df4-linux-headers-4.19.16/include/linux/input.h  at line 14 col 1
Warning: Can't find file "sys/types.h" in directories
        /nix/store/gcfdxwj20x5lni3y66jbg9w59h394df4-linux-headers-4.19.16/include/linux
        .
  Asked for by: /nix/store/gcfdxwj20x5lni3y66jbg9w59h394df4-linux-headers-4.19.16/include/linux/input.h  at line 15 col 1
Warning: Can't find file "linux/types.h" in directories
        /nix/store/gcfdxwj20x5lni3y66jbg9w59h394df4-linux-headers-4.19.16/include/linux
        .
  Asked for by: /nix/store/gcfdxwj20x5lni3y66jbg9w59h394df4-linux-headers-4.19.16/include/linux/input.h  at line 16 col 1
[ 3 of 13] Compiling Text.XkbCommon.KeyboardState ( dist/build/Text/XkbCommon/KeyboardState.hs, dist/build/Text/XkbCommon/KeyboardState.o )
[ 4 of 13] Compiling Text.XkbCommon.Keymap ( dist/build/Text/XkbCommon/Keymap.hs, dist/build/Text/XkbCommon/Keymap.o )
[ 5 of 13] Compiling Text.XkbCommon.Keysym ( dist/build/Text/XkbCommon/Keysym.hs, dist/build/Text/XkbCommon/Keysym.o )
[ 6 of 13] Compiling Text.XkbCommon.KeysymPatterns ( dist/build/Text/XkbCommon/KeysymPatterns.hs, dist/build/Text/XkbCommon/KeysymPatterns.o )
[ 7 of 13] Compiling Text.XkbCommon.ParseDefines ( Text/XkbCommon/ParseDefines.hs, dist/build/Text/XkbCommon/ParseDefines.o )
[ 8 of 13] Compiling Text.XkbCommon.ModList ( Text/XkbCommon/ModList.hs, dist/build/Text/XkbCommon/ModList.o )
[ 9 of 13] Compiling Text.XkbCommon.KeysymList ( Text/XkbCommon/KeysymList.hs, dist/build/Text/XkbCommon/KeysymList.o )
[10 of 13] Compiling Text.XkbCommon.Constants ( Text/XkbCommon/Constants.hs, dist/build/Text/XkbCommon/Constants.o )
[11 of 13] Compiling Text.XkbCommon.KeycodeList ( Text/XkbCommon/KeycodeList.hs, dist/build/Text/XkbCommon/KeycodeList.o )

Text/XkbCommon/KeycodeList.hs:1:1: error:
    Exception when trying to run compile-time code:
      Language/Preprocessor/Cpphs/MacroPass.hs:(96,9)-(97,68): Non-exhaustive patterns in Cmd (Just hd) : _

    Code: runIO genKeycodes >>= return
  |
1 | {-# LANGUAGE TemplateHaskell #-}
  | ^
[12 of 13] Compiling Text.XkbCommon.Types ( Text/XkbCommon/Types.hs, dist/build/Text/XkbCommon/Types.o )
[13 of 13] Compiling Text.XkbCommon   ( Text/XkbCommon.hs, dist/build/Text/XkbCommon.o )
builder for '/nix/store/pl5ms9648s32rn5p6fv5pdb1ki95ipqm-xkbcommon-0.0.3.drv' failed with exit code 1
```

It seems like the issue is that some of the header files that are expected to be available are not present as part of the derivation. Seems like the relevant header file is linux/input.hs:

https://github.com/ongy/haskell-xkbcommon/blob/a1455b51c053289b1b5b27d19d4159180647228d/Text/XkbCommon/ParseDefines.hs#L37g 

If my understanding is correct, what this is doing is basically using the cpp to expand the include directive. I tried adding pkgs.linuxHeaders as a librarySystemDepends but this didn't really help. Can someone with more experience with this sort of thing maybe point me in the right direction w.r.t. how I might make an include directive like that work?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63933
