From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.caffeine: init at revision unstable-2017-06-21
Date: Tue, 27 Jun 2017 17:03:15 +0000
Message-ID: <26901.rc124335395@nixpkgs.nixlore.dev>
In-Reply-To: <26901.patch.f2b1dd945292@nixpkgs.nixlore.dev>
References: <26901@nixpkgs.nixlore.dev> <26901.patch.f2b1dd945292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26901#discussion_r124335395
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/caffeine/default.nix b/pkgs/desktops/gnome-3/extensions/caffeine/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchFromGitHub, glib, gettext, bash }:
> +
> +stdenv.mkDerivation rec {
> +  name = "gnome-shell-extension-caffeine-${version}";
> +  version = "ce0d0d4d3a9fed4b35b82cf59609a00502862271";

We prefer `unstable-<year>-<month>-<day>` as version number for projects without releases over git hashes, as the first scheme is sortable, when updating packages with `nix-env`.
