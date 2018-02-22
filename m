From: "xurei" <xurei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman : 5.5.2 -> 5.5.3
Date: Thu, 22 Feb 2018 11:42:16 +0000
Message-ID: <35201.rc169930916@nixpkgs.nixlore.dev>
In-Reply-To: <35201.rc169230611@nixpkgs.nixlore.dev>
References: <35201@nixpkgs.nixlore.dev> <35201.rc169230611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35201#discussion_r169930916
X-GitHub-Login: xurei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
> @@ -16,10 +16,15 @@ stdenv.mkDerivation rec {
>  
>    buildPhase = ":";   # nothing to build
>  
> +  icon = fetchurl {
> +    url = "https://www.getpostman.com/img-rebrand/logo.png";

Why not take it from the software tarball ? 

I get that it's useful to download an icon *if there is none in the main package*, but why can't I use the one from the package if there is ?
