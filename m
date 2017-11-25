From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kompose: init at 1.5.0
Date: Sat, 25 Nov 2017 13:10:33 +0000
Message-ID: <32026.rc153045565@nixpkgs.nixlore.dev>
In-Reply-To: <32026.patch.f607cc966957@nixpkgs.nixlore.dev>
References: <32026@nixpkgs.nixlore.dev> <32026.patch.f607cc966957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32026#discussion_r153045565
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kompose/default.nix b/pkgs/applications/networking/cluster/kompose/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, lib, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  name = "kompose-${version}";
> +  version = "v1.5.0";

The common pattern in nixpkgs is to have the version number be just `version = "1.5.0";` and the rev in `fetchFromGithub` be `rev = "v${version}";`
