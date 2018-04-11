From: "roconnor-blockstream" <roconnor-blockstream@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trezord: 1.2.1 -> 2.0.12
Date: Wed, 11 Apr 2018 13:50:23 +0000
Message-ID: <38704.rc180760445@nixpkgs.nixlore.dev>
In-Reply-To: <38704.rc180643637@nixpkgs.nixlore.dev>
References: <38704@nixpkgs.nixlore.dev> <38704.rc180643637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38704#discussion_r180760445
X-GitHub-Login: roconnor-blockstream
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

Done.
