From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv silently ignore the mime files of packages
Date: Fri, 20 Dec 2019 10:43:29 +0000
Message-ID: <13134.c567880990@nixpkgs.nixlore.dev>
In-Reply-To: <13134@nixpkgs.nixlore.dev>
References: <13134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13134#issuecomment-567880990
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went ahead and added `nix-env` postInstall hook support. This is horribly hacky, but it works for me - I can update whatever home cache files I want after `nix-env -i/-e/-u`.

It works like this:
- first, we wrap `nix-env` command and install the package as `hiPrio` (so it overrides original `nix-env` from Nix)
- there we run `nix-env` as usual
- then we test if `~/.nix-profile/manifest.nix` was changed after the command. If it was changed, we launch mimeinfo.cache hook
  - which creates a temp directory, copies all the `share/applications` stuff and builds there a `mimeinfo.cache` file
  - and installs to current profile
  - this creates an extra profile generation, which is bad, but not THAT bad
```
with import <nixpkgs> {};
let
  mimeinfo = builtins.toFile "mimeinfo.nix" ''
    with import <nixpkgs> {};
    pkgs.runCommand "mimeinfo.cache" {} '''
      mkdir -p $out/share/applications
      echo "--------"
      echo "Regenerating ~/.nix-profile/share/applications/mimeinfo.cache..."
      echo "--------"
      cp ''${./mimeinfo.cache} $out/share/applications/mimeinfo.cache
    '''
  '';
in lib.hiPrio (writeScriptBin "nix-env" ''
  set -e
  NIX="$(${coreutils}/bin/readlink -f $(which nix-build))"
  NIX="$(${coreutils}/bin/dirname "$NIX")"
  "$NIX/nix-env" "$@"
  [ -z "$NIX_ENV_NO_HOOKS" ] || exit 0

   >&2 echo "Running nix-env postHook..."

  mimeinfo_cache_hook() {
    lastHash=$(cat ~/.cache/nix/manifest.sha256 || echo -en)
    newHash=($(sha256sum ~/.nix-profile/manifest.nix))
    if [[ "$lastHash" != "$newHash" ]]; then
      WORK_DIR=$(mktemp -d)
      function cleanup {
        rm -rf "$WORK_DIR"
      }
      trap cleanup EXIT INT
      ${xorg.lndir}/bin/lndir -silent ~/.nix-profile/share/applications $WORK_DIR
      ${xorg.lndir}/bin/lndir -silent ~/.local/share/applications $WORK_DIR

      ${desktop-file-utils}/bin/update-desktop-database $WORK_DIR
      cp ${mimeinfo} $WORK_DIR/mimeinfo.nix
      "$NIX/nix-env" -if $WORK_DIR/mimeinfo.nix
      echo "$newHash" > ~/.cache/nix/manifest.sha256
    fi
  }

  mimeinfo_cache_hook
'')
```
Install this with `nix-env -if path/to/nix-env-with-hooks.nix`
