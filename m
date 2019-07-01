From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] olm: Allow building on Darwin
Date: Mon, 01 Jul 2019 03:24:36 +0000
Message-ID: <63958.rc298871297@nixpkgs.nixlore.dev>
In-Reply-To: <63958.rc298844184@nixpkgs.nixlore.dev>
References: <63958@nixpkgs.nixlore.dev> <63958.rc298844184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63958#discussion_r298871297
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/olm/default.nix b/pkgs/development/libraries/olm/default.nix
> @@ -22,5 +22,8 @@ stdenv.mkDerivation rec {
>    # requires optimisation but memory operations are compiled with -O0
>    hardeningDisable = ["fortify"];
>  
> +  buildFlags = if stdenv.cc.isClang then [ "CC=clang" ] else null;

Thank you! Fixed.
