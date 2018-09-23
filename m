From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to load postgreSQL plugins without service module
Date: Sun, 23 Sep 2018 04:42:58 +0000
Message-ID: <47200.c423791582@nixpkgs.nixlore.dev>
In-Reply-To: <47200@nixpkgs.nixlore.dev>
References: <47200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47200#issuecomment-423791582
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
nix-build -E 'with import <nixpkgs> {}; callPackage ./nix.conf/postgresql-and-plugins-10.4/default.nix {}'


{ stdenv, fetchFromGitHub, pkgs, postgresql, ... }:
pkgs.buildEnv rec {
  name = "postgresql-and-plugins-10.4";
  paths = [ postgresql postgresql.lib pkgs.postgis pkgs.pgjwt pkgs.pgtap ] ;
  buildInputs = [ pkgs.makeWrapper ];
  postBuild =
    ''
      mkdir -p $out/bin
      rm $out/bin/{pg_config,postgres,pg_ctl}
      cp --target-directory=$out/bin ${postgresql}/bin/{postgres,pg_config,pg_ctl}
      wrapProgram $out/bin/postgres --set NIX_PGLIBDIR $out/lib
    '';
}
```
