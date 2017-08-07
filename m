From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix `hoogleLocal` and `hoogle.nix` WIP
Date: Mon, 07 Aug 2017 19:27:45 +0000
Message-ID: <27991.rc131742860@nixpkgs.nixlore.dev>
In-Reply-To: <27991.patch.e9e25ec5fe77@nixpkgs.nixlore.dev>
References: <27991@nixpkgs.nixlore.dev> <27991.patch.e9e25ec5fe77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27991#discussion_r131742860
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -331,7 +335,7 @@ stdenv.mkDerivation ({
>      ''}
>  
>      ${optionalString enableSeparateDocOutput ''
> -    for x in $doc/share/doc/html/src/*.html; do
> +    for x in ${docdir "$doc"}/html/src/*.html; do

Please keep the old code here.
