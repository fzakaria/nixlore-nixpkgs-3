From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Migrate some go builds from buildGoPackage to buildGoModule
Date: Wed, 29 Apr 2020 06:00:52 +0000
Message-ID: <86282.rc417083288@nixpkgs.nixlore.dev>
In-Reply-To: <86282.rc417043137@nixpkgs.nixlore.dev>
References: <86282@nixpkgs.nixlore.dev> <86282.rc417043137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86282#discussion_r417083288
X-GitHub-Login: Mic92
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

In the long term we should also introduce a `go2nix` for `buildGoModule`.
