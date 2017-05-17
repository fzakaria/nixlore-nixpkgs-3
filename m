From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fontconfig config/cache derivation for when fonts are required during build-time
Date: Wed, 17 May 2017 07:25:59 +0000
Message-ID: <25828.c302008510@nixpkgs.nixlore.dev>
In-Reply-To: <25828@nixpkgs.nixlore.dev>
References: <25828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25828#issuecomment-302008510
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now wrote a hook as well:

```nix
  # A hook for matplotlib for drawing text with ghostscript.
  # Note that you need to add matplotlib yourself.
  matplotlibHook = let
    fontsConf = pkgs.makeFontsCache {
      fontDirectories = [
        "${pkgs.ghostscript}/share/ghostscript/fonts"
      ];
    };
  in pkgs.makeSetupHook {
    deps = with pkgs; [ fontconfig texlive.combined.scheme-full fontconfig ghostscript ];
    substitutions = { inherit fontsConf; };
  } ./matplotlib.sh;
```

```sh
# Note that we do not use a phase because the hook is
# used with runCommand

# preConfigurePhases+=" matplotlibPhase"

# matplotlibPhase() {
runHook preMatplotlib
export FONTCONFIG_FILE=@fontsConf@
export HOME=$(readlink -f ".");
echo $FONTCONFIG_FILE
echo $HOME
runHook postMatplotlib
# }
```
although it now appears it might not be needed.
