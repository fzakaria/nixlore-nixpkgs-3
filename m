From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmc-mpris: init at 2019-04-12
Date: Sat, 27 Jul 2019 10:44:19 +0000
Message-ID: <64891.rc307961568@nixpkgs.nixlore.dev>
In-Reply-To: <64891.patch.f4e30f87d716@nixpkgs.nixlore.dev>
References: <64891@nixpkgs.nixlore.dev> <64891.patch.f4e30f87d716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64891#discussion_r307961568
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/web-media-controller/default.nix b/pkgs/applications/misc/web-media-controller/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitHub, cmake, pkgconfig, glib, pcre, json-glib }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "wmc-mpris";
> +  name = "${pname}-unstable";

`name` won't have a `version` if we do this.
Can you make `unstable` a part of `version? I don't think we've updated the docs for this.
