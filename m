From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hsqldb: 1.8.0 -> 2.5.0
Date: Thu, 07 Nov 2019 23:48:20 +0000
Message-ID: <70941.rc343932316@nixpkgs.nixlore.dev>
In-Reply-To: <70941.patch.bfbffd3c8288@nixpkgs.nixlore.dev>
References: <70941@nixpkgs.nixlore.dev> <70941.patch.bfbffd3c8288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70941#discussion_r343932316
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/hsqldb/default.nix b/pkgs/development/libraries/java/hsqldb/default.nix
> @@ -1,19 +1,35 @@
> [...]
> -}:
> +{ stdenv, fetchurl, unzip, makeWrapper, jre }:
>  
> -stdenv.mkDerivation {
> -  name = "hsqldb-2.4.0";
> -  builder = ./builder.sh;
> +stdenv.mkDerivation rec {
> +  name = "hsqldb";

```suggestion
  pname = "hsqldb";
```
