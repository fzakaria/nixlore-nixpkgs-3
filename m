From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fribidi: fix cross compilation
Date: Wed, 17 Jul 2019 08:27:13 +0000
Message-ID: <64655.rc304278200@nixpkgs.nixlore.dev>
In-Reply-To: <64655.patch.82f934f0fabb@nixpkgs.nixlore.dev>
References: <64655@nixpkgs.nixlore.dev> <64655.patch.82f934f0fabb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64655#discussion_r304278200
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fribidi/default.nix b/pkgs/development/libraries/fribidi/default.nix
> @@ -33,13 +31,14 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  checkInptus = [ python3 ];
> +  doCheck = true;
> +  checkInputs = [ python3 ];
>  
>    meta = with stdenv.lib; {
> -    homepage = https://github.com/fribidi/fribidi;
> +    homepage = "https://github.com/fribidi/fribidi";

Unnecessary change.
