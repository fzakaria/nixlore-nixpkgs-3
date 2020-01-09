From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: enable PGRP_PIPE when building on recent kernels as well #77055
Date: Thu, 09 Jan 2020 08:32:50 +0000
Message-ID: <77196.rc364610575@nixpkgs.nixlore.dev>
In-Reply-To: <77196.rc363987638@nixpkgs.nixlore.dev>
References: <77196@nixpkgs.nixlore.dev> <77196.rc363987638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77196#discussion_r364610575
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/4.4.nix b/pkgs/shells/bash/4.4.nix
> @@ -71,10 +72,9 @@ stdenv.mkDerivation rec {
>  
>    # Note: Bison is needed because the patches above modify parse.y.
>    depsBuildBuild = [ buildPackages.stdenv.cc ];
> -  nativeBuildInputs = [ bison ]
> +  nativeBuildInputs = [ bison autoconf ]

(avoided requiring autoconf without having to mess with compile flags by indeed patching `configure` itself as well)
