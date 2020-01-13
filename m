From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hakuneko: 1.4.2 -> 5.0.8
Date: Mon, 13 Jan 2020 17:15:53 +0000
Message-ID: <77552.rc365924249@nixpkgs.nixlore.dev>
In-Reply-To: <77552.patch.c095386b46d6@nixpkgs.nixlore.dev>
References: <77552@nixpkgs.nixlore.dev> <77552.patch.c095386b46d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77552#discussion_r365924249
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hakuneko/default.nix b/pkgs/tools/misc/hakuneko/default.nix
> @@ -1,28 +1,89 @@
> [...]
> -  version = "1.4.2";
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/hakuneko/hakuneko_${version}_src.tar.gz";
> -    sha256 = "76a63fa05e91b082cb5a70a8abacef005354e99978ff8b1369f7aa0af7615d52";
> +  version = "5.0.8";
> +
> +  meta = with stdenv.lib; {

meta is usually defined inside the derivation. There is no reason to define version outside either
