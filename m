From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.4.11 -> 0.4.12
Date: Wed, 05 Jul 2017 17:52:03 +0000
Message-ID: <27150.rc125713135@nixpkgs.nixlore.dev>
In-Reply-To: <27150.patch.5b9f4e160d3e@nixpkgs.nixlore.dev>
References: <27150@nixpkgs.nixlore.dev> <27150.patch.5b9f4e160d3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27150#discussion_r125713135
X-GitHub-Login: pbogdan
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

I believe this shouldn't be needed, I don't think `mkDerivation` cares about `version` attribute.
