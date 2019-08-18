From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 7.9p1 -> 8.0p1
Date: Sun, 18 Aug 2019 23:13:42 +0000
Message-ID: <66708.rc315006815@nixpkgs.nixlore.dev>
In-Reply-To: <66708.rc314792651@nixpkgs.nixlore.dev>
References: <66708@nixpkgs.nixlore.dev> <66708.rc314792651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66708#discussion_r315006815
X-GitHub-Login: edef1c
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

Whoops. That was a rebase mistake, I'll fix that.
