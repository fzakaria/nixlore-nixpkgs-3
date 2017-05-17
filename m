From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fontconfig config/cache derivation for when fonts are required during build-time
Date: Wed, 17 May 2017 06:58:05 +0000
Message-ID: <25828.c302003174@nixpkgs.nixlore.dev>
In-Reply-To: <25828@nixpkgs.nixlore.dev>
References: <25828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25828#issuecomment-302003174
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get matplotlib working I had to set `$HOME` because matplotlib needs a cache as well. Note that an absolute path is required or else we run into https://github.com/matplotlib/matplotlib/issues/3823#issuecomment-302001141.

The following is an example of what worked for me:
```nix
  plot = let
    fontsConf = pkgs.makeFontsCache {
      fontDirectories = [
        "${pkgs.ghostscript}/share/ghostscript/fonts"
      ];
    };
  in runCommand "propagation-plots" {
      buildInputs = [
        (python.withPackages(ps: with ps; [ acoustics h5store matplotlib]) )
        texlive.combined.scheme-full
        fontconfig
        pkgs.ghostscript
      ];
      FONTCONFIG_FILE=fontsConf;
    } ''
      # We set $HOME because matplotlib needs to build a cache in order to plot.
      export HOME=$(readlink -f ".");
      mkdir -p $out
      python3 ${./plot.py} ${computations} $out

    '';
```
