From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update PyPy and FOSS EDA tools
Date: Wed, 14 Aug 2019 07:05:44 +0000
Message-ID: <66596.rc313730433@nixpkgs.nixlore.dev>
In-Reply-To: <66596.patch.6f4f493891d4@nixpkgs.nixlore.dev>
References: <66596@nixpkgs.nixlore.dev> <66596.patch.6f4f493891d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66596#discussion_r313730433
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/icestorm/default.nix b/pkgs/development/tools/icestorm/default.nix
> @@ -1,23 +1,21 @@
>  { stdenv, fetchFromGitHub
>  , pkgconfig, libftdi
>  , python3, pypy3
> +, usePyPy ? stdenv.isx86_64 /* pypy3 seems broken on i686 */

please document here the motivation for using pypy as a default, given that is quite uncommon.
