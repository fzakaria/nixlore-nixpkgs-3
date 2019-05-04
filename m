From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squirrel-sql: Add MSSQL driver.
Date: Sat, 04 May 2019 01:10:05 +0000
Message-ID: <55626.rc280963572@nixpkgs.nixlore.dev>
In-Reply-To: <55626.rc280962163@nixpkgs.nixlore.dev>
References: <55626@nixpkgs.nixlore.dev> <55626.rc280962163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55626#discussion_r280963572
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mssql/jdbc/default.nix b/pkgs/servers/sql/mssql/jdbc/default.nix
> @@ -0,0 +1,15 @@
> +{stdenv, fetchurl, ant, unzip}:
> +
> +stdenv.mkDerivation rec {
> +  name = "mssql-jdbc-7.2.0.jre8";

You also might consider using `version` and `pname` to reduce typing and chance of mistake, like so:
```
stdenv.mkDerivation rec {
  pname = "mssql-jdbc";
  version = "7.2.0";
  builder = ./builder.sh;

  src = fetchurl {
    url = "https://github.com/Microsoft/mssql-jdbc/releases/download/v${version}/${pname}-${version}.jre8.jar";
    sha256 = "1552brlwk7471ngmr1m08cjxl7bxascgrsmvrnq7d3kj4i9z7j96";
  };
```
