From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harmonist: init at 0.1
Date: Sat, 25 May 2019 06:13:24 +0000
Message-ID: <62030.rc287552784@nixpkgs.nixlore.dev>
In-Reply-To: <62030.patch.e38110ab6c5f@nixpkgs.nixlore.dev>
References: <62030@nixpkgs.nixlore.dev> <62030.patch.e38110ab6c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62030#discussion_r287552784
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/harmonist/default.nix b/pkgs/games/harmonist/default.nix
> @@ -0,0 +1,34 @@
> +{stdenv, fetchurl, buildGoPackage}:
> +
> +buildGoPackage rec {
> +
> +  name = "harmonist-${version}";

Can be replaced by `pname = "harmonist";`. Then name will be built by itself.
