From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kind: init at 2ae73f8e
Date: Sun, 14 Oct 2018 08:50:44 +0000
Message-ID: <47967.rc224984925@nixpkgs.nixlore.dev>
In-Reply-To: <47967.rc224723532@nixpkgs.nixlore.dev>
References: <47967@nixpkgs.nixlore.dev> <47967.rc224723532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47967#discussion_r224984925
X-GitHub-Login: offlinehacker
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

So it is 20181003 = 2018 October 3, the day of referenced commit
