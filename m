From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Migrate some go builds from buildGoPackage to buildGoModule
Date: Wed, 29 Apr 2020 04:12:18 +0000
Message-ID: <86282.rc417056914@nixpkgs.nixlore.dev>
In-Reply-To: <86282.rc417043137@nixpkgs.nixlore.dev>
References: <86282@nixpkgs.nixlore.dev> <86282.rc417043137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86282#discussion_r417056914
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/meme/default.nix b/pkgs/applications/graphics/meme/default.nix
> @@ -1,19 +1,20 @@
> -{ stdenv, buildGoPackage, fetchFromGitHub }:
> +{ stdenv, buildGoModule, fetchFromGitHub, runCommand }:
>  
> -buildGoPackage rec {
> +buildGoModule rec {

https://github.com/golang/go/wiki/Modules#go-modules

In general, modules are the supported way forward. vendor directories are mostly used to provide backwards compatibility, as well as save time downloading code (i.e. go install -mod=vendor is default if there is a vendor directory). As long as a go.mod and go.sum file exist in the repo, we should flip over to using it.
