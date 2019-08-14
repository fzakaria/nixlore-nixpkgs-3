From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update PyPy and FOSS EDA tools
Date: Wed, 14 Aug 2019 07:15:34 +0000
Message-ID: <66596.rc313733260@nixpkgs.nixlore.dev>
In-Reply-To: <66596.rc313730433@nixpkgs.nixlore.dev>
References: <66596@nixpkgs.nixlore.dev> <66596.rc313730433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66596#discussion_r313733260
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/icestorm/default.nix b/pkgs/development/tools/icestorm/default.nix
> @@ -1,23 +1,21 @@
>  { stdenv, fetchFromGitHub
>  , pkgconfig, libftdi
>  , python3, pypy3
> +, usePyPy ? stdenv.isx86_64 /* pypy3 seems broken on i686 */

ok, I added a comment
