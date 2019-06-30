From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.xkbcommon template haskell phase is failing
Date: Sun, 30 Jun 2019 00:30:00 +0000
Message-ID: <63933.c506996935@nixpkgs.nixlore.dev>
In-Reply-To: <63933@nixpkgs.nixlore.dev>
References: <63933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63933#issuecomment-506996935
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The output above is actually with a basic overlay that adds the linuxHeaders in an overlay that looks like:

```
_: pkgs: {
  haskellPackages = pkgs.haskellPackages.override (old: {
    overrides =
      pkgs.lib.composeExtensions (old.overrides or (_: _: {}))
      (self: super: {
        xkbcommon = pkgs.haskell.lib.overrideCabal (
          self.callCabal2nix "xkbcommon" ./.
          { inherit (pkgs) libxkbcommon; }
        ) (current: {
          # buildInputs = current.buildInputs ++ [ pkgs.linuxHeaders ];
          librarySystemDepends = current.librarySystemDepends ++ [ pkgs.linuxHeaders pkgs.glibc ];
        });
      });
  });
}
```

Without that, the output is:
```
Preprocessing library for xkbcommon-0.0.3..
Building library for xkbcommon-0.0.3..
[ 1 of 13] Compiling Text.XkbCommon.InternalTypes ( dist/build/Text/XkbCommon/InternalTypes.hs, dist/build/Text/XkbCommon/InternalTypes.o )
[ 2 of 13] Compiling Text.XkbCommon.Context ( dist/build/Text/XkbCommon/Context.hs, dist/build/Text/XkbCommon/Context.o )
[ 3 of 13] Compiling Text.XkbCommon.KeyboardState ( dist/build/Text/XkbCommon/KeyboardState.hs, dist/build/Text/XkbCommon/KeyboardState.o )
[ 4 of 13] Compiling Text.XkbCommon.Keymap ( dist/build/Text/XkbCommon/Keymap.hs, dist/build/Text/XkbCommon/Keymap.o )
[ 5 of 13] Compiling Text.XkbCommon.Keysym ( dist/build/Text/XkbCommon/Keysym.hs, dist/build/Text/XkbCommon/Keysym.o )
[ 6 of 13] Compiling Text.XkbCommon.KeysymPatterns ( dist/build/Text/XkbCommon/KeysymPatterns.hs, dist/build/Text/XkbCommon/KeysymPatterns.o )
Warning: Can't find file "sys/time.h" in directories
        /nix/store/yi01h84z709wf02id8hsb170z53wvk7r-glibc-2.27-dev/include/linux
        .
  Asked for by: /nix/store/yi01h84z709wf02id8hsb170z53wvk7r-glibc-2.27-dev/include/linux/input.h  at line 13 col 1
Warning: Can't find file "sys/ioctl.h" in directories
        /nix/store/yi01h84z709wf02id8hsb170z53wvk7r-glibc-2.27-dev/include/linux
        .
  Asked for by: /nix/store/yi01h84z709wf02id8hsb170z53wvk7r-glibc-2.27-dev/include/linux/input.h  at line 14 col 1
Warning: Can't find file "sys/types.h" in directories
        /nix/store/yi01h84z709wf02id8hsb170z53wvk7r-glibc-2.27-dev/include/linux
        .
  Asked for by: /nix/store/yi01h84z709wf02id8hsb170z53wvk7r-glibc-2.27-dev/include/linux/input.h  at line 15 col 1
Warning: Can't find file "linux/types.h" in directories
        /nix/store/yi01h84z709wf02id8hsb170z53wvk7r-glibc-2.27-dev/include/linux
        .
  Asked for by: /nix/store/yi01h84z709wf02id8hsb170z53wvk7r-glibc-2.27-dev/include/linux/input.h  at line 16 col 1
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
builder for '/nix/store/8cddas65l4bcr34scb75iirv988ysr5b-xkbcommon-0.0.3.drv' failed with exit code 1
error: build of '/nix/store/8cddas65l4bcr34scb75iirv988ysr5b-xkbcommon-0.0.3.drv' failed
```
