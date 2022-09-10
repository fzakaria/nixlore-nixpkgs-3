From: "VolodiaPG" <VolodiaPG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: SVPManager
Date: Sat, 10 Sep 2022 15:05:39 +0000
Message-ID: <64344.c1242748349@nixpkgs.nixlore.dev>
In-Reply-To: <64344@nixpkgs.nixlore.dev>
References: <64344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64344#issuecomment-1242748349
X-GitHub-Login: VolodiaPG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After spending some time trying to make sense of the progress posted here, I stumbled upon [Lan Tian's blog describing how to package SVP](https://lantian.pub/en/article/modify-computer/nixos-packaging.lantian/). He encapsulates the package to make it thinks it is executing on a FHS-compliant (linux-standard) filesystem. The reason, citing Lan Tian:
> Other closed source ones, to avoid being cracked, will check their own integrities, and refuse to start if their binary files are ever changed. [SVP video interpolation software](https://www.svp-team.com/get/), for example, is one of them.

His contribution is also available—and looks up-to-date at the moment of writing—on the [NUR inititive](https://nur.nix-community.org/) published [here](https://github.com/nix-community/nur-combined/tree/master/repos/xddxdd/pkgs/svp/default.nix#L164) and works perfectly once you setup the NUR channel.

P.S.
Additionally, I am also putting a wrapper of mine to make the gnome shortcut able to execute on a wayland session.
```nix
# configuration.nix

# MPV w/ vapoursynth support, as required by SVP
nixpkgs.config.packageOverrides = pkgs: rec {
    # mistune = pkgs.mistune_2_0;
    mpv = (pkgs.mpv-unwrapped.override {
      vapoursynthSupport = true;
      vapoursynth = pkgs.vapoursynth;
    }).overrideAttrs (old: rec {
      wafConfigureFlags = old.wafConfigureFlags ++ [ "--enable-vapoursynth" ];
    });
  };

environment.systemPackages = with pkgs; [
    # MPV
    (mpv-with-scripts.override { scripts = [ mpvScripts.mpris ]; })

    # SVP-related requirements
    libsForQt5.qt5.qtwayland # Allow SVP to run on wayland
    (pkgs.callPackage ../pkgs/svp { })
    # ...
]

```
```nix
# In svp/default.nix
{
  pkgs ? import <nixpkgs> {},
  lib ? pkgs.lib,
}:
let
  originalPackage = pkgs.nur.repos.xddxdd.svp;

  # We use `overrideAttrs` instead of defining a new `mkDerivation` to keep
  # the original package's `output`, `passthru`, and so on.
  svpOverridenWayland = originalPackage.overrideAttrs (old: {
    name = "svp-overriden-with-wayland";

    # Using `buildCommand` replaces the original packages build phases.
    buildCommand = ''
      set -euo pipefail

      ${
        # Copy original files, for each split-output (`out`, `dev` etc.).
        # E.g. `${package.dev}` to `$dev`, and so on. If none, just "out".
        # Symlink all files from the original package to here (`cp -rs`),
        # to save disk space.
        # We could alternatiively also copy (`cp -a --no-preserve=mode`).
        lib.concatStringsSep "\n"
          (map
            (outputName:
              ''
                echo "Copying output ${outputName}"
                set -x
                cp -rs --no-preserve=mode "${originalPackage.${outputName}}" "''$${outputName}"
                set +x
              ''
            )
            (old.outputs or ["out"])
          )
      }

      # Change `Exec` in the desktop entry to insert an env variable forcing wayland for QT5
      # Make the file to be not a symlink by full copying using `install` first.
      # This also makes it writable (files in the nix store have `chmod -w`).
      install -v "${originalPackage}"/share/applications/svp-manager4.desktop "$out"/share/applications/svp-manager4.desktop
      sed -i -e 's/Exec=/Exec=env QT_QPA_PLATFORM=wayland /g' "$out"/share/applications/svp-manager4.desktop
    '';
  });
in
  svpOverridenWayland
```
