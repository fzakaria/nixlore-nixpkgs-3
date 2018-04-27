From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: add a fromGit argument so it can be overridden
Date: Fri, 27 Apr 2018 08:33:10 +0000
Message-ID: <39093.rc184624230@nixpkgs.nixlore.dev>
In-Reply-To: <39093.patch.d268450bbf20@nixpkgs.nixlore.dev>
References: <39093@nixpkgs.nixlore.dev> <39093.patch.d268450bbf20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39093#discussion_r184624230
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -6,13 +6,14 @@
> [...]
>  }:
>  
>  let
>  
>    sh = busybox-sandbox-shell;
>  
> -  common = { name, suffix ? "", src, fromGit ? false }: stdenv.mkDerivation rec {
> +  common = { name, suffix ? "", src, fromGit ? fromGit }: stdenv.mkDerivation rec {

This creates an infinite recursion during eval. One of the two `fromGit` variables needs renaming.
