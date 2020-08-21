From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rethinkdb: 2.3.6 -> 2.4.0, fix
Date: Fri, 21 Aug 2020 20:29:45 +0000
Message-ID: <87828.rc474941925@nixpkgs.nixlore.dev>
In-Reply-To: <87828.patch.bc82c4a74d6d@nixpkgs.nixlore.dev>
References: <87828@nixpkgs.nixlore.dev> <87828.patch.bc82c4a74d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87828#discussion_r474941925
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/rethinkdb/default.nix b/pkgs/servers/nosql/rethinkdb/default.nix
> @@ -1,24 +1,19 @@
> -{ stdenv, fetchurl, which, m4
> +{ clangStdenv, fetchurl, which, m4
>  , protobuf, boost, zlib, curl, openssl, icu, jemalloc, libtool
>  , python2Packages, makeWrapper
>  }:
>  
> +let stdenv = clangStdenv; in
> +

generally this is done in `top-level/all-packages.nix`
```
 rethinkdb = callPackage ../servers/nosql/rethinkdb {
   stdenv = clangStdenv; 
   libtool = darwin.cctools;
 };
