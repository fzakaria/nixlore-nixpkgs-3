From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamPlay Compatibility Tools: Proton-GE, Boxtron, Roberta, Luxtorpeda
Date: Sun, 14 Nov 2021 11:45:37 +0000
Message-ID: <73323.c968274771@nixpkgs.nixlore.dev>
In-Reply-To: <73323@nixpkgs.nixlore.dev>
References: <73323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73323#issuecomment-968274771
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming you use nvfetcher and home-manager it is reasonably straight forward to have a semi automatic process:
nvfetcher sources.toml
``` toml
[luxtorpeda]
src.github = "luxtorpeda-dev/luxtorpeda"
src.from_pattern = "v(\\d*)"
src.to_pattern = "\\1"
fetch.url = "https://github.com/luxtorpeda-dev/luxtorpeda/releases/download/v$ver/luxtorpeda-$ver.tar.xz"

[proton-ge]
src.github = "GloriousEggroll/proton-ge-custom"
fetch.url = "https://github.com/GloriousEggroll/proton-ge-custom/releases/download/$ver/Proton-$ver.tar.gz"
```
then you can have simple derivations for those releases
``` nix
{ lib, stdenv, sources }:
stdenv.mkDerivation rec {
  inherit (sources.luxtorpeda) pname src version;

  nativeBuildInputs = [ ];

  installPhase = ''
    mkdir -p $out
    mv * $out/
  '';
}
```
and the same for proton-ge
and to automatically put them in the correct folder you can use
```
  # proton is very large and slows down the boot when linking, therefore only copy the files when necessary
  home.activation = lib.mkIf global-config.programs.steam.enable
    {
      proton-ge = (lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        target="${xdgData}/Steam/compatibilitytools.d/Proton-${pkgs.proton-ge.version}"
        if ! [ -d "$target" ]; then
          cp -R ${pkgs.proton-ge} "$target"
          chmod -R u+w "$target" # not strictly necessary...
        fi
      '');
    };

  # luxtorpeda has another kind of versioning and is much smaller we can safely link it
  xdg.dataFile = lib.mkIf global-config.programs.steam.enable {
    luxtorpeda = {
      recursive = true;
      source = "${pkgs.luxtorpeda}";
      target = "Steam/compatibilitytools.d/luxtorpeda";
    };
  };
```
in you home-manager configuration.
In total this puts the prebuilt releases in the correct place for steam to detect and thanks to the steam-run environment they simply work.
For nixpkgs I think this solution is not suitable at all but for a selfrolled config it fits the bill.
