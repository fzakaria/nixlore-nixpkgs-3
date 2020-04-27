From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitAndTools.gitin: init at 0.27.8
Date: Mon, 27 Apr 2020 15:37:14 +0000
Message-ID: <86070.rc415919776@nixpkgs.nixlore.dev>
In-Reply-To: <86070.patch.72716b7a6fd4@nixpkgs.nixlore.dev>
References: <86070@nixpkgs.nixlore.dev> <86070.patch.72716b7a6fd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86070#discussion_r415919776
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/gitin/default.nix b/pkgs/applications/version-management/git-and-tools/gitin/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub, pkgconfig, libgit2 }:
> +
> +let
> +  libgit2_0_27 = libgit2.overrideAttrs (oldAttrs: rec {

Why do you override it?
