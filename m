From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-subcopy: init at 0.1.0
Date: Sat, 23 May 2020 08:03:58 +0000
Message-ID: <72153.rc429525406@nixpkgs.nixlore.dev>
In-Reply-To: <72153.patch.5b1fde26c37e@nixpkgs.nixlore.dev>
References: <72153@nixpkgs.nixlore.dev> <72153.patch.5b1fde26c37e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72153#discussion_r429525406
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/git-subcopy/default.nix b/pkgs/development/tools/git-subcopy/default.nix
> @@ -0,0 +1,30 @@
> +{ callPackage, lib, fetchFromGitLab }:
> +
> +let
> +  pname = "git-subcopy";
> +  version = "0.1.0";
> +
> +  package = (callPackage ./Cargo.nix {}).rootCrate.build;
> +in package.overrideAttrs (attrs: {

How did you generate that `Cargo.nix`? And why not use `rustPlatform`?
