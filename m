From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add support for *.dmg archives on OS X
Date: Fri, 19 Feb 2016 16:18:10 +0000
Message-ID: <12969.c186283848@nixpkgs.nixlore.dev>
In-Reply-To: <12969@nixpkgs.nixlore.dev>
References: <12969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12969#issuecomment-186283848
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found out that `libdmg-hsfplus` is part of the `xpwn` package (`development/mobile/xpwn/default.nix`). So I've added a shell hook in the `xpwn` package:
``` bash
unpackCmdHooks+=(_tryUnpackDmg)
_tryUnpackDmg() {
    if ! [[ "$curSrc" =~ \.dmg$ ]]; then return 1; fi
    dmg extract "$curSrc" image.hfs
    hfsplus image.hfs extractall .
}
```
Then I've added `setupHook = ./setup-hook.sh;` to `development/mobile/xpwn/default.nix`.

Now I've created a local `sublime3.nix` package to test it:
```
with import <nixpkgs> {};
let
    build = "3103";
in stdenv.mkDerivation {
    name = "sublimetext3-${build}";
    src = fetchurl {
        name = "sublime.dmg";
        url = "https://download.sublimetext.com/Sublime%20Text%20Build%20${build}.dmg";
        sha256 = "7eef51e1a344f238de2f69bb9f888e46ed9083133616249f31189db958f321b5";
    };
    phases = ["unpackPhase" "buildPhase" "installPhase"];
    buildInputs = [ xpwn ];
    installPhase = ''
        mkdir -p $out
        mkdir -p $out/Applications
        cp -R "Sublime Text.app" "$out/Applications"
    '';
    meta = {
    };
}
```
When running `nix-env -if sublime3.nix --option build-use-sandbox false` the `hfsplus image.hfs extractall .` step fails with `error: Cannot open volume.`. Any ideas why? [If you look at the xcode package where a dmg is also unpacked and installed](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/xcode/default.nix#L25) you can see that the usage of `dmg` and `hfsplus` seems to be alright.
