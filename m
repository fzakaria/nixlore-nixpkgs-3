From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesos: fix on darwin by disabling java interface
Date: Thu, 05 Apr 2018 21:57:17 +0000
Message-ID: <38468.rc179612465@nixpkgs.nixlore.dev>
In-Reply-To: <38468.rc179611191@nixpkgs.nixlore.dev>
References: <38468@nixpkgs.nixlore.dev> <38468.rc179611191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38468#discussion_r179612465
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

Oh! Thank you! I actually knew about this, but could not remember how to find that name. I will try to update now.
