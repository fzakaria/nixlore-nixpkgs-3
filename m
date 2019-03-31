From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blur-effect: init at 1.1.3
Date: Sun, 31 Mar 2019 09:53:17 +0000
Message-ID: <58566.rc270658591@nixpkgs.nixlore.dev>
In-Reply-To: <58566.patch.56488c92572e@nixpkgs.nixlore.dev>
References: <58566@nixpkgs.nixlore.dev> <58566.patch.56488c92572e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58566#discussion_r270658591
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/blur-effect/default.nix b/pkgs/tools/graphics/blur-effect/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchFromGitHub, pkgconfig, cmake, gdk_pixbuf, libGL, mesa }:
> +
> +stdenv.mkDerivation rec {
> +  name = "${pname}-${version}";

This is not needed if `pname` and `version` are set.
