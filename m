From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: prepare for enabling strictDeps
Date: Sun, 19 Apr 2026 10:41:48 +0000
Message-ID: <511229.rc3106694354@nixpkgs.nixlore.dev>
In-Reply-To: <511229.patch.294d3bdb0102@nixpkgs.nixlore.dev>
References: <511229@nixpkgs.nixlore.dev> <511229.patch.294d3bdb0102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511229#discussion_r3106694354
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260419104148.qU7gxysrw3JoVWP2suupk1e4vysIiN4VZwSMb2e5Y80@z>

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -190,7 +190,7 @@ builtins.intersectAttrs super {
>  
>    # Use the default version of mysql to build this package (which is actually mariadb).
>    # test phase requires networking
> -  mysql = dontCheck super.mysql;
> +  mysql = dontCheck (addBuildTool pkgs.buildPackages.libmysqlclient super.mysql);

We don't want to link against `libmysqlclient` from `pkgsBuildHost`.

```suggestion
  mysql = dontCheck (addBuildTool pkgs.libmysqlclient.dev super.mysql);
```
