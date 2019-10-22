From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusb1: enable compiling with musl
Date: Tue, 22 Oct 2019 02:18:50 +0000
Message-ID: <71563.rc337311093@nixpkgs.nixlore.dev>
In-Reply-To: <71563.patch.08c017205c4b@nixpkgs.nixlore.dev>
References: <71563@nixpkgs.nixlore.dev> <71563.patch.08c017205c4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71563#discussion_r337311093
X-GitHub-Login: nh2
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

Please give the expression `stdenv.isLinux && !stdenv.hostPlatform.isMusl` an explicit name, like you did in https://github.com/NixOS/nixpkgs/pull/71560/files#diff-85094d104476de3887410bbe74b0de87R57, because that prevents that people accidentally update only 1 of the 2 locations in the future.
