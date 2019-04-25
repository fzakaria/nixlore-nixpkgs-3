From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grip-0.8: indexed grip
Date: Thu, 25 Apr 2019 03:02:51 +0000
Message-ID: <60182.rc278383316@nixpkgs.nixlore.dev>
In-Reply-To: <60182.r230435019@nixpkgs.nixlore.dev>
References: <60182@nixpkgs.nixlore.dev> <60182.r230435019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60182#discussion_r278383316
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/grip/default.nix b/pkgs/tools/text/grip/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchFromGitHub, boost, pkgconfig, cmake }:
> +
> +stdenv.mkDerivation rec {
> +  name = "grip-${version}";

Please replace this with `pname = "grip";`
