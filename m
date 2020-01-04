From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fragments: init at 1.3
Date: Sat, 04 Jan 2020 23:32:55 +0000
Message-ID: <56793.rc363060509@nixpkgs.nixlore.dev>
In-Reply-To: <56793.patch.0dcfad692f20@nixpkgs.nixlore.dev>
References: <56793@nixpkgs.nixlore.dev> <56793.patch.0dcfad692f20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56793#discussion_r363060509
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/fragments/default.nix b/pkgs/applications/networking/p2p/fragments/default.nix
> @@ -0,0 +1,56 @@
> +{ stdenv, fetchgit, meson, ninja, cmake, desktop-file-utils, automake, autoconf, libtool, libevent, openssl, zlib, pkgconfig, libgee, curl, vala, glib, python3, gtk3, libhandy, hicolor-icon-theme, wrapGAppsHook }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "fragments";
> +  version = "1.3";
> +
> +  src = fetchgit {

Please use `fetchFromGitLab` because
1. It allows us to fix GitLab specific issues
2. It might be more efficient
