From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusb-compat: 0.1.5 -> 0.1.7 && change libusb source to GitHub
Date: Sun, 14 Oct 2018 20:27:48 +0000
Message-ID: <48434.rc225007503@nixpkgs.nixlore.dev>
In-Reply-To: <48434.patch.aa63d51a34d0@nixpkgs.nixlore.dev>
References: <48434@nixpkgs.nixlore.dev> <48434.patch.aa63d51a34d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48434#discussion_r225007503
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libusb1/default.nix b/pkgs/development/libraries/libusb1/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "libusb-1.0.22";
> +  name = "libusb-${version}";
> +  version = "1.0.22";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/libusb/${name}.tar.bz2";
> +    url = "https://github.com/libusb/libusb/releases/download/v${version}/${name}.tar.bz2";

Couldn't fetchFromGitHub here be used instead? The release pages don't seem to contain anything other than just the source code.
