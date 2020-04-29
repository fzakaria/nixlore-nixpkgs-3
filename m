From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Migrate some go builds from buildGoPackage to buildGoModule
Date: Wed, 29 Apr 2020 06:23:35 +0000
Message-ID: <86282.rc417090340@nixpkgs.nixlore.dev>
In-Reply-To: <86282.rc417086652@nixpkgs.nixlore.dev>
References: <86282@nixpkgs.nixlore.dev> <86282.rc417086652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86282#discussion_r417090340
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hivemind/default.nix b/pkgs/applications/misc/hivemind/default.nix
> @@ -1,9 +1,8 @@
> [...]
> +{ stdenv, buildGoModule, fetchFromGitHub, runtimeShell }:
>  
> -buildGoPackage rec {
> +buildGoModule rec {
>    pname = "hivemind";
> -  version = "1.0.6";
> -  goPackagePath = "github.com/DarthSim/hivemind";
> +  version = "2020-04-28";

Upstream for this is just pretty bad at releasing packages - 1.0.6 is over a year out of date and no releases have been tagged since then.
