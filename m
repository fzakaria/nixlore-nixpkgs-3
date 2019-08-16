From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 7.9p1 -> 8.0p1
Date: Fri, 16 Aug 2019 16:19:39 +0000
Message-ID: <66708.rc314792651@nixpkgs.nixlore.dev>
In-Reply-To: <66708.patch.dc257229606b@nixpkgs.nixlore.dev>
References: <66708@nixpkgs.nixlore.dev> <66708.patch.dc257229606b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66708#discussion_r314792651
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -13,16 +13,16 @@ let
> [...]
>    };
>  
>  in
>  with stdenv.lib;
>  stdenv.mkDerivation rec {
> -  pname = "openssh";
> -  version = if hpnSupport then "7.8p1" else "7.9p1";
> +  name = "openssh-${version}";

What is the reason of moving away from ```pname```?
