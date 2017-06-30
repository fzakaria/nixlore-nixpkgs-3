From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update gambit and gerbil
Date: Fri, 30 Jun 2017 23:43:23 +0000
Message-ID: <26947.rc125147472@nixpkgs.nixlore.dev>
In-Reply-To: <26947.patch.9ceff588efee@nixpkgs.nixlore.dev>
References: <26947@nixpkgs.nixlore.dev> <26947.patch.9ceff588efee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26947#discussion_r125147472
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/default.nix b/pkgs/development/compilers/gerbil/default.nix
> @@ -20,6 +33,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    buildPhase = ''
> +    substituteInPlace "src/std/build-config.ss" --replace '#f)' '#t)'

This needs a comment and seems fragile for updates.
