From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rspamd: add hyperscan, drop obsoleted dependencies
Date: Fri, 23 Nov 2018 19:11:01 +0000
Message-ID: <49915.rc236008532@nixpkgs.nixlore.dev>
In-Reply-To: <49915.patch.3e1acb0b44fb@nixpkgs.nixlore.dev>
References: <49915@nixpkgs.nixlore.dev> <49915.patch.3e1acb0b44fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49915#discussion_r236008532
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hyperscan/default.nix b/pkgs/development/libraries/hyperscan/default.nix
> @@ -0,0 +1,71 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, ragel, python27
> +, boost
> +}:
> +
> +assert stdenv.isx86_64;

should this not be moved towards a platform restriction in the `meta` attribute?
