From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: `compose` and `pipe` functions
Date: Wed, 04 Apr 2018 10:09:43 +0000
Message-ID: <38422.rc179088801@nixpkgs.nixlore.dev>
In-Reply-To: <38422.rc179084627@nixpkgs.nixlore.dev>
References: <38422@nixpkgs.nixlore.dev> <38422.rc179084627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38422#discussion_r179088801
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -3,7 +3,7 @@
>  let
>    inherit (args) stdenv makeWrapper;
>    inherit (stdenv) lib isDarwin;
> -  inherit (lib) overrideDerivation;
> +  inherit (lib) overrideDerivation compose;

Hmmm... you're right - it doesn't looks like that expression was actually in use there. I'll drop the inherit.
