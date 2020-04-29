From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Migrate some go builds from buildGoPackage to buildGoModule
Date: Wed, 29 Apr 2020 04:13:49 +0000
Message-ID: <86282.rc417057171@nixpkgs.nixlore.dev>
In-Reply-To: <86282.rc417043137@nixpkgs.nixlore.dev>
References: <86282@nixpkgs.nixlore.dev> <86282.rc417043137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86282#discussion_r417057171
X-GitHub-Login: zowoq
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

See https://github.com/NixOS/nixpkgs/issues/84826 for some discussion about this.
