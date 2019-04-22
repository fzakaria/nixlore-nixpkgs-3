From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modd: init at 0.8
Date: Mon, 22 Apr 2019 20:22:14 +0000
Message-ID: <59898.rc277422516@nixpkgs.nixlore.dev>
In-Reply-To: <59898.patch.d5c65caaae27@nixpkgs.nixlore.dev>
References: <59898@nixpkgs.nixlore.dev> <59898.patch.d5c65caaae27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59898#discussion_r277422516
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/modd/default.nix b/pkgs/development/tools/modd/default.nix
> @@ -0,0 +1,22 @@
> +{ buildGoPackage, fetchFromGitHub, stdenv }:
> +
> +buildGoPackage rec {
> +  name = "modd-${version}";

Use `pname = "modd"` instead, which was recently introduced, will set `name` automatically
