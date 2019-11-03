From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of vc4 cross-compile
Date: Sun, 03 Nov 2019 16:34:54 +0000
Message-ID: <72657.rc341860643@nixpkgs.nixlore.dev>
In-Reply-To: <72657.patch.4aa1ffae041b@nixpkgs.nixlore.dev>
References: <72657@nixpkgs.nixlore.dev> <72657.patch.4aa1ffae041b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72657#discussion_r341860643
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/vc4/newlib.nix b/pkgs/development/misc/vc4/newlib.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, texinfo, flex, bison, fetchFromGitHub, crossLibcStdenv, buildPackages }:
> +
> +crossLibcStdenv.mkDerivation {
> +  name = "newlib";
> +  src = fetchFromGitHub {
> +    owner = "itszor";
> +    repo = "newlib-vc4";

Perhaps we should merge the "mainline", "msp430", and "vc4" newlib's into a shared derivation to make this a little easier to maintain (presumably you only want one "newlib" at a time). I hadn't realized how many forks of newlib existed! Not necessary for this PR though.
