From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Migrate some go builds from buildGoPackage to buildGoModule
Date: Wed, 29 Apr 2020 06:11:48 +0000
Message-ID: <86282.rc417086652@nixpkgs.nixlore.dev>
In-Reply-To: <86282@nixpkgs.nixlore.dev>
References: <86282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86282#discussion_r417086652
X-GitHub-Login: sveitser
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

The package builds and runs with the changes. I was a bit confused by the new version tag at first. I noticed that some packages in this PR have an "unstable" tag in the version or package name.
