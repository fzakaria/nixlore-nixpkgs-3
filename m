From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zoneminder: Fix package and service build
Date: Thu, 04 Jul 2019 18:06:38 +0000
Message-ID: <63824.rc300476777@nixpkgs.nixlore.dev>
In-Reply-To: <63824.rc298502319@nixpkgs.nixlore.dev>
References: <63824@nixpkgs.nixlore.dev> <63824.rc298502319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63824#discussion_r300476777
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/zoneminder/default.nix b/pkgs/servers/zoneminder/default.nix
> @@ -89,6 +89,8 @@ in stdenv.mkDerivation rec {
>  
>    patches = [
>      ./default-to-http-1dot1.patch
> +    # Explicitly link with dynamic linking library to fix build
> +    ./link-with-libdl.patch

Is that alright?
