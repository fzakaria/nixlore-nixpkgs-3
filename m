From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] featherpad: init at 0.9.1
Date: Wed, 24 Oct 2018 07:24:36 +0000
Message-ID: <48868.rc227668835@nixpkgs.nixlore.dev>
In-Reply-To: <48868.patch.039f9fbb5b69@nixpkgs.nixlore.dev>
References: <48868@nixpkgs.nixlore.dev> <48868.patch.039f9fbb5b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48868#discussion_r227668835
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/featherpad/default.nix b/pkgs/applications/editors/featherpad/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchurl, pkgconfig, qt5 }:
> +
> +with qt5;
> +
> +stdenv.mkDerivation rec {
> +  version = "0.9.1";
> +  name = "featherpad-${version}";
> +  src = fetchurl {

Could you use `fetchFromGitHub`?
