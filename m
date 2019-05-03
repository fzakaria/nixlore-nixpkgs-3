From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microsoft_gsl: 2017-02-13 -> 2.0.0
Date: Fri, 03 May 2019 19:01:01 +0000
Message-ID: <60884.rc280892885@nixpkgs.nixlore.dev>
In-Reply-To: <60884.patch.4c305b73b6de@nixpkgs.nixlore.dev>
References: <60884@nixpkgs.nixlore.dev> <60884.patch.4c305b73b6de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60884#discussion_r280892885
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/microsoft_gsl/default.nix b/pkgs/development/libraries/microsoft_gsl/default.nix
> @@ -1,23 +1,23 @@
> [...]
>    nativeBuild = stdenv.hostPlatform == stdenv.buildPlatform;
>  in
>  stdenv.mkDerivation rec {
>    name = "microsoft_gsl-${version}";
> -  version = "2017-02-13";
> +  version = "2.0.0";
>  
>    src = fetchgit {

Please use the source archive instead of `fetchgit` (from a cursory glance it does not appear to me that `fetchgit` will do so by itself).
