From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusb1: enable compiling with musl
Date: Tue, 22 Oct 2019 10:00:43 +0000
Message-ID: <71563.rc337427461@nixpkgs.nixlore.dev>
In-Reply-To: <71563.rc337311093@nixpkgs.nixlore.dev>
References: <71563@nixpkgs.nixlore.dev> <71563.rc337311093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71563#discussion_r337427461
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libusb1/default.nix b/pkgs/development/libraries/libusb1/default.nix
> @@ -13,12 +13,15 @@ stdenv.mkDerivation (rec {
> [...]
>  
>    NIX_LDFLAGS = stdenv.lib.optionalString stdenv.isLinux "-lgcc_s";
>  
> -  preFixup = stdenv.lib.optionalString stdenv.isLinux ''
> +  configureFlags =
> +    stdenv.lib.optional stdenv.hostPlatform.isMusl "--disable-udev";
> +
> +  preFixup = stdenv.lib.optionalString (stdenv.isLinux && !stdenv.hostPlatform.isMusl) ''

I have fixed this in f4fc02e as suggested in https://github.com/NixOS/nixpkgs/pull/71575#issuecomment-544782754.
