From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circleci: init at 0.0.4705-deba4df
Date: Thu, 19 Jul 2018 19:12:50 +0000
Message-ID: <43608.rc203840617@nixpkgs.nixlore.dev>
In-Reply-To: <43608.patch.c9dbefca5935@nixpkgs.nixlore.dev>
References: <43608@nixpkgs.nixlore.dev> <43608.patch.c9dbefca5935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43608#discussion_r203840617
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/circleci/default.nix b/pkgs/applications/misc/circleci/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchurl, bash }:
> +
> +stdenv.mkDerivation rec {
> +  name = "circleci-${version}";
> +  version = "0.0.4705-deba4df";
> +
> +  src = fetchurl {

Please use `fetchFromGitHub`.
