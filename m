From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider changing `nixpkgs-overlays` to a list of paths
Date: Wed, 05 Jul 2017 18:19:24 +0000
Message-ID: <27065.c313184810@nixpkgs.nixlore.dev>
In-Reply-To: <27065@nixpkgs.nixlore.dev>
References: <27065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27065#issuecomment-313184810
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think NIX_PATH should remain as simple as possible. The `key=val` format is already overloading the traditional use of shell variables. If you want dynamic behavior, you can do just about anything with shell scripting, where manipulations of the environment are most apposite, anyway. For instance, you can inject overlays into existing channels using something like this, embedded in a user's bashrc:

    declare -A overlays
    overlays[overlay1]=https://github.com/knedlsepp/nixpkgs-overlays/archive/master.tar.gz
    overlays[overlay2]=https://github.com/knedlsepp/nixpkgs-overlays/archive/master.tar.gz

    injectOverlays() {
      local base="$1"; shift
      local -a overlay_names=("$@")
      nix-build --no-out-link -E "{ pkgs ? import <$base> {} }: pkgs.writeText ''hooked-$base-default.nix'' ''{ overlays ? [], ... }@args: import \${pkgs.path} (args // { overlays = [ $(for k in "${overlay_names[@]}"; do echo "(import <$k>) "; done)] ++ overlays; })''"
    }

    ORIG_NIX_PATH=$NIX_PATH
    HOOKED_NIX_PATH=$(for k in "${!overlays[@]}"; do echo -n $k=${overlays[$k]}: ; done)
    HOOKED_NIX_PATH+=nixpkgs-untouched=$(injectOverlays nixpkgs):
    HOOKED_NIX_PATH+=nixpkgs=$(injectOverlays nixpkgs overlay1 overlay2):
    HOOKED_NIX_PATH+=nixpkgs2=$(injectOverlays nixpkgs overlay2):
    HOOKED_NIX_PATH+=$ORIG_NIX_PATH

    NIX_PATH=$HOOKED_NIX_PATH
    nix-build '<nixpkgs-untouched>' --no-out-link -A pythonPackages.pytest-flask # not found because overlays are absent
    nix-build '<nixpkgs>' --no-out-link -A pythonPackages.pytest-flask
    nix-build '<nixpkgs2>' --no-out-link -A pythonPackages.pytest-flask

(Change the `overlays` associative array, the compositions in HOOKED_NIX_PATHS, and the `pythonPackages` built at the end, to test)
