From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gitstatus: init at 20190506
Date: Wed, 08 May 2019 03:15:01 +0000
Message-ID: <61116.rc281900105@nixpkgs.nixlore.dev>
In-Reply-To: <61116.patch.c9d1a0d2520c@nixpkgs.nixlore.dev>
References: <61116@nixpkgs.nixlore.dev> <61116.patch.c9d1a0d2520c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61116#discussion_r281900105
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/gitstatus/default.nix b/pkgs/applications/version-management/git-and-tools/gitstatus/default.nix
> @@ -0,0 +1,28 @@
> +{callPackage, stdenv, fetchFromGitHub, ...}:
> +
> +stdenv.mkDerivation rec {
> +  name = "gitstatus-${version}";

use `pname = "gistatus"` instead, mkDerivation will generate the same `name` automatically.
