From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using postgis & postgresql inside a nix-shell
Date: Wed, 04 Apr 2018 00:13:41 +0000
Message-ID: <38369.c378438913@nixpkgs.nixlore.dev>
In-Reply-To: <38369@nixpkgs.nixlore.dev>
References: <38369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38369#issuecomment-378438913
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference here is my working expression:

```nix
{
  pkgs ? import (fetchTarball https://github.com/NixOS/nixpkgs-channels/archive/49a0ecc49b491c1f1a6f329d3d4fc9cf559b18aa.tar.gz) {}
}:
  with pkgs;
  let
    pg = (pg:
      buildEnv {
        name = "postgresql-and-plugins-${(builtins.parseDrvName pg.name).version}";
        paths = [ pg pg.lib (postgis.override { postgresql = pg; }) ];
        buildInputs = [ makeWrapper ];
        postBuild = ''
          mkdir -p $out/bin
          rm $out/bin/{pg_config,postgres,pg_ctl}
          cp --target-directory=$out/bin ${pg}/bin/{postgres,pg_config,pg_ctl}
          wrapProgram $out/bin/postgres --set NIX_PGLIBDIR $out/lib
        '';
      }
    );
  in
    stdenv.mkDerivation {
      name = "locater";
      buildInputs = [ (pg postgresql) ];
    }
```
