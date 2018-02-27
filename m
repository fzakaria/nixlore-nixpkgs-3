From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Tue, 27 Feb 2018 17:49:00 +0000
Message-ID: <30882.rc171008748@nixpkgs.nixlore.dev>
In-Reply-To: <30882.rc152262148@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev> <30882.rc152262148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#discussion_r171008748
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ti-rpc/default.nix b/pkgs/development/libraries/ti-rpc/default.nix
> @@ -15,6 +15,10 @@ stdenv.mkDerivation rec {
>      sed -es"|/etc/netconfig|$out/etc/netconfig|g" -i doc/Makefile.in tirpc/netconfig.h
>    '';
>  
> +  configureFlags = ''

Made conditional.
