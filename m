From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boohu: init at 0.10.0
Date: Wed, 03 Oct 2018 16:39:35 +0000
Message-ID: <47381.rc222382399@nixpkgs.nixlore.dev>
In-Reply-To: <47381.rc222273369@nixpkgs.nixlore.dev>
References: <47381@nixpkgs.nixlore.dev> <47381.rc222273369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47381#discussion_r222382399
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/boohu/default.nix b/pkgs/games/boohu/default.nix
> @@ -0,0 +1,38 @@
> +{stdenv, lib, fetchurl, buildGoPackage, ansiTag ? false}:

If we can remove `platforms` depends whether `buildGoPackage` sets a default value. Otherwise it will be not build on hydra.
