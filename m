From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trezord: 1.2.1 -> 2.0.12
Date: Wed, 11 Apr 2018 06:09:20 +0000
Message-ID: <38704.rc180643637@nixpkgs.nixlore.dev>
In-Reply-To: <38704.patch.a60e17438ea3@nixpkgs.nixlore.dev>
References: <38704@nixpkgs.nixlore.dev> <38704.patch.a60e17438ea3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38704#discussion_r180643637
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/trezord/default.nix b/pkgs/servers/trezord/default.nix
> @@ -1,65 +1,31 @@
> [...]
> -in
> +buildGoPackage rec {
> +  name = "trezord-go-${version}";
> +  version = "2.0.12";
>  
> -stdenv.mkDerivation rec {
> -  name = "trezord-${version}";
> +  buildInputs = [clang];

Rather than using `clang` to work around the issue you can use `hardeningDisable = [ "fortify" ];`.

See https://github.com/NixOS/nixpkgs/blob/b81ca435e6367ddbca29846bfb6ae3b538e67a6c/pkgs/applications/altcoins/go-ethereum.nix for an example
