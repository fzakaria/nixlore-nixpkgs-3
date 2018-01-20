From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qca2 and qca-qt5: use system CA certificates
Date: Sat, 20 Jan 2018 14:56:23 +0000
Message-ID: <33466.rc162784437@nixpkgs.nixlore.dev>
In-Reply-To: <33466.patch.c9545d8c905a@nixpkgs.nixlore.dev>
References: <33466@nixpkgs.nixlore.dev> <33466.patch.c9545d8c905a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33466#discussion_r162784437
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qca2/default.nix b/pkgs/development/libraries/qca2/default.nix
> @@ -14,6 +14,12 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  # tells CMake to use this CA bundle file if it is accessible
> +  preConfigure = ''export QC_CERTSTORE_PATH=/etc/ssl/certs/ca-certificates.crt'';

What happens at runtime?
