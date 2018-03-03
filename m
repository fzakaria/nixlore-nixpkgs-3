From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Cross-compiled NixOS
Date: Sat, 03 Mar 2018 21:23:03 +0000
Message-ID: <36187.rc172029137@nixpkgs.nixlore.dev>
In-Reply-To: <36187.rc172028202@nixpkgs.nixlore.dev>
References: <36187@nixpkgs.nixlore.dev> <36187.rc172028202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36187#discussion_r172029137
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
> @@ -139,7 +139,7 @@ let
>  
>    manual-combined = runCommand "nixos-manual-combined"
>      { inherit sources;
> -      buildInputs = [ libxml2 libxslt ];
> +      nativeBuildInputs = [ buildPackages.libxml2 buildPackages.libxslt ];

@dezgeg No, because the magic autoresolution for nativeBuildInputs essentially relies on being inside of a `callPackage`d function (this is an oversimplification, but I don't think it's misleading in this context. @Ericson2314 ?). Because we simply have a top-level `with pkgs` in this file, we don't get that benefit.

Note that we are working toward infrastructure that doesn't rely on the "splicing" hack that causes this behavior.
