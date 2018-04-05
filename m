From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesos: fix on darwin by disabling java interface
Date: Thu, 05 Apr 2018 22:33:41 +0000
Message-ID: <38468.rc179618994@nixpkgs.nixlore.dev>
In-Reply-To: <38468.rc179611191@nixpkgs.nixlore.dev>
References: <38468@nixpkgs.nixlore.dev> <38468.rc179611191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38468#discussion_r179618994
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

It is not correct that libleveldb.dylib, libleveldb.dylib.1, libleveldb.dylib.1.18 are just copies and not symlinks. However, I propose to just use my original fix. This is because the issue is temporary and will likely be gone by next release of leveldb that is going to use cmake.
