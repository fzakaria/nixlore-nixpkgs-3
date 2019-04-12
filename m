From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boringtun: init at 20190407
Date: Fri, 12 Apr 2019 19:15:27 +0000
Message-ID: <59345.rc275032459@nixpkgs.nixlore.dev>
In-Reply-To: <59345.patch.6ad4a95654cb@nixpkgs.nixlore.dev>
References: <59345@nixpkgs.nixlore.dev> <59345.patch.6ad4a95654cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59345#discussion_r275032459
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/boringtun/default.nix b/pkgs/tools/networking/boringtun/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitHub, rustPlatform }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "boringtun";
> +  version = "0.2.0";

The Github page does not show any release yet and states that the software is still under security review. I would suggest to use `20190407` as version number to indicate that it is an unstable version.
