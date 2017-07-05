From: "dbrock" <dbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.4.11 -> 0.4.12
Date: Wed, 05 Jul 2017 18:07:07 +0000
Message-ID: <27150.rc125716997@nixpkgs.nixlore.dev>
In-Reply-To: <27150.rc125713135@nixpkgs.nixlore.dev>
References: <27150@nixpkgs.nixlore.dev> <27150.rc125713135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27150#discussion_r125716997
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/solc/default.nix b/pkgs/development/compilers/solc/default.nix
> @@ -1,28 +1,30 @@
> [...]
>  }; in
>  
> -let commit = "68ef5810593e7c8092ed41d5f474dd43141624eb"; in
> -
> -stdenv.mkDerivation rec {
> -  version = "0.4.11";
> +stdenv.mkDerivation {
> +  inherit version;

Ah, thanks. Removing.
