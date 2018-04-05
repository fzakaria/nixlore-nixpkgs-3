From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesos: fix on darwin by disabling java interface
Date: Thu, 05 Apr 2018 22:31:05 +0000
Message-ID: <38468.rc179618541@nixpkgs.nixlore.dev>
In-Reply-To: <38468.rc179611191@nixpkgs.nixlore.dev>
References: <38468@nixpkgs.nixlore.dev> <38468.rc179611191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38468#discussion_r179618541
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/leveldb/default.nix b/pkgs/development/libraries/leveldb/default.nix
> @@ -15,7 +15,12 @@ stdenv.mkDerivation rec {
>      make all leveldbutil libmemenv.a
>    '';
>  
> -  installPhase = "
> +  installPhase = (stdenv.lib.optionalString stdenv.isDarwin ''

@LnL7 
It doesn't quite work for libleveldb:
```
% otool -D $(nix-build -A leveldb .)/lib/lib*dylib*
/nix/store/d1hyikxwzcvzbqj9x6mqqsf9xs91lbj2-leveldb-1.18/lib/libleveldb.dylib:
/nix/store/d1hyikxwzcvzbqj9x6mqqsf9xs91lbj2-leveldb-1.18/lib/libleveldb.dylib
/nix/store/d1hyikxwzcvzbqj9x6mqqsf9xs91lbj2-leveldb-1.18/lib/libleveldb.dylib.1:
/private/var/folders/1f/2mj_ng1n2y3_wc59fgw3fn_r0000gn/T/nix-build-leveldb-1.18.drv-0/source/libleveldb.dylib.1
/nix/store/d1hyikxwzcvzbqj9x6mqqsf9xs91lbj2-leveldb-1.18/lib/libleveldb.dylib.1.18:
/private/var/folders/1f/2mj_ng1n2y3_wc59fgw3fn_r0000gn/T/nix-build-leveldb-1.18.drv-0/source/libleveldb.dylib.1
```
