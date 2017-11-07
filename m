From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP:Refactor Idris packaging infrastructure
Date: Tue, 07 Nov 2017 18:02:05 +0000
Message-ID: <31327.rc149454010@nixpkgs.nixlore.dev>
In-Reply-To: <31327.patch.947e7d80b41d@nixpkgs.nixlore.dev>
References: <31327@nixpkgs.nixlore.dev> <31327.patch.947e7d80b41d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31327#discussion_r149454010
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/idris-modules/build-idris-package.nix b/pkgs/development/idris-modules/build-idris-package.nix
> @@ -2,40 +2,56 @@
> [...]
> +{ stdenv, idrisPackages, gmp }:
> +  { idrisDeps ? []
> +  , pkgName
> +  , version
> +  , src
> +  , meta
> +  , extraBuildInputs ? []
> +  , postPatch ? ""

Looks like this isn't referenced below.
