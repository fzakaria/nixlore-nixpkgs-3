From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kind: init at 2ae73f8e
Date: Mon, 15 Oct 2018 07:36:30 +0000
Message-ID: <47967.rc225063342@nixpkgs.nixlore.dev>
In-Reply-To: <47967.rc224723532@nixpkgs.nixlore.dev>
References: <47967@nixpkgs.nixlore.dev> <47967.rc224723532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47967#discussion_r225063342
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kind/default.nix b/pkgs/development/tools/kind/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, lib, buildGoPackage, fetchFromGitHub }:
> +
> +with stdenv.lib;
> +
> +buildGoPackage rec {
> +  name = "kind-${version}";
> +  version = "20181003-${stdenv.lib.strings.substring 0 7 rev}";

Hmm, not sure to understand:/
In fact, I was talking about missing dashes: `s/20181003/2018-10-03`.

Also, I think the date is more the date of the day you are writing the package since the goal is to have an ordered package name. But in this PR, `10-03` is fine.
