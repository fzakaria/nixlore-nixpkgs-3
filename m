From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warzone: 3.2.3 -> 3.3.0
Date: Sun, 08 Sep 2019 09:03:39 +0000
Message-ID: <66500.rc321998995@nixpkgs.nixlore.dev>
In-Reply-To: <66500.patch.3516b1ddc58a@nixpkgs.nixlore.dev>
References: <66500@nixpkgs.nixlore.dev> <66500.patch.3516b1ddc58a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66500#discussion_r321998995
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/warzone2100/default.nix b/pkgs/games/warzone2100/default.nix
> @@ -11,17 +12,25 @@ let
> [...]
>  
> -stdenv.mkDerivation rec {
> -  version = "3.2.3";
> -  name = "${pname}-${version}";
> +mkDerivation rec {
> +  inherit pname;
> +  version  = "3.3.0";
> +  checkout = "20190831-182824-924bf1e";

Is this actually used?
