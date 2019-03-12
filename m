From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tds_fdw: init a 1.0.8
Date: Tue, 12 Mar 2019 04:03:18 +0000
Message-ID: <57465.rc264514576@nixpkgs.nixlore.dev>
In-Reply-To: <57465.patch.285f421e1145@nixpkgs.nixlore.dev>
References: <57465@nixpkgs.nixlore.dev> <57465.patch.285f421e1145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57465#discussion_r264514576
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/tds_fdw.nix b/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchFromGitHub, postgresql, freetds }:
> +
> +stdenv.mkDerivation rec {
> +  name = "tds_fdw-${version}";

name will automatically be generated if you do:
```suggestion
  pname = "tds_fdw";
```
