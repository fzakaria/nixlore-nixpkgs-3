From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using postgis & postgresql inside a nix-shell
Date: Tue, 03 Apr 2018 23:56:50 +0000
Message-ID: <38369.c378436067@nixpkgs.nixlore.dev>
In-Reply-To: <38369@nixpkgs.nixlore.dev>
References: <38369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38369#issuecomment-378436067
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johnchildren When I try something like this:

```nix
{
  pkgs ? import (fetchTarball https://github.com/NixOS/nixpkgs-channels/archive/831ef4756e372bfff77332713ae319daa3a42742.tar.gz) {}
}:
  let pg = pkgs.postgresql;
      mypg = pkgs.buildEnv {
        name = "mypostgresql";
        paths = [ pg pg.lib (pkgs.postgis.override { postgresql = pg; }) ];
        buildInputs = [ pkgs.makeWrapper ];
        postBuild = ''
          rm $out/bin
          mkdir -p $out/bin
          cp --target-directory=$out/bin ${pg}/bin/{postgres,pg_config,pg_ctl,initdb,createdb}
          wrapProgram $out/bin/postgres --set NIX_PGLIBDIR $out/lib
        '';
      };
  in
    pkgs.stdenv.mkDerivation {
      name = "locater";
      buildInputs = [ mypg ];
    }
```

There's  an error: 

```
error: while evaluating the attribute ‘buildInputs’ of the derivation ‘locater’ at /nix/store/1sdb620smqzfsx23xrgfj33x71b05fmc-831ef4756e372bfff77332713ae319daa3a42742.tar.gz/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute ‘pkgs’ of the derivation ‘mypostgresql’ at /nix/store/1sdb620smqzfsx23xrgfj33x71b05fmc-831ef4756e372bfff77332713ae319daa3a42742.tar.gz/pkgs/stdenv/generic/make-derivation.nix:148:11:
cannot convert a function to JSON
```

The culprit is: `(pkgs.postgis.override { postgresql = pg; })`. Maybe a bug in the postgis expression?

---

The problem here is because of this commit https://github.com/NixOS/nixpkgs-channels/commit/b2f53c76f83cbe91bb9c765b7a3aaaa50336d653 which made `(pkgs.postgis.override { postgresql = pg; })` available to be used instead of `(pkgs.postgis.override { postgresql = pg; }).v_2_1_4`.
