From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Cross-compiled NixOS
Date: Thu, 01 Mar 2018 21:16:03 +0000
Message-ID: <36187.rc171695924@nixpkgs.nixlore.dev>
In-Reply-To: <36187.rc171693033@nixpkgs.nixlore.dev>
References: <36187@nixpkgs.nixlore.dev> <36187.rc171693033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36187#discussion_r171695924
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/bind/default.nix b/pkgs/servers/dns/bind/default.nix
> @@ -13,6 +14,8 @@ stdenv.mkDerivation rec {
>      sha256 = "10iwkghl5g50b7wc17bsb9wa0dh2gd57bjlk6ynixhywz6dhx1r9";
>    };
>  
> +  preConfigure = "export AR=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}ar";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/bintools-wrapper/setup-hook.sh#L75
