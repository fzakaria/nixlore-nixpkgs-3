From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ftp: init at 1.4.0
Date: Fri, 07 Jul 2017 07:48:23 +0000
Message-ID: <27177.rc126087620@nixpkgs.nixlore.dev>
In-Reply-To: <27177.patch.14f208344542@nixpkgs.nixlore.dev>
References: <27177@nixpkgs.nixlore.dev> <27177.patch.14f208344542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27177#discussion_r126087620
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/git-ftp/default.nix b/pkgs/development/tools/git-ftp/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, stdenv, fetchFromGitHub, pandoc, man-db }:
> +stdenv.mkDerivation rec {
> +  name = "git-ftp-${version}";
> +  version = "1.4.0";
> +  src = fetchFromGitHub {
> +    owner = "git-ftp";
> +    repo = "git-ftp";
> +    rev = "2c22f5118d61070449532a524db77bf810c13b97";

Please use the release tag instead of the revision.
