From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontforge-gtk: Add support for libspiro.
Date: Thu, 09 Feb 2017 14:51:40 +0000
Message-ID: <22521.rc100322182@nixpkgs.nixlore.dev>
In-Reply-To: <22521.patch.4cd7b284e8b1@nixpkgs.nixlore.dev>
References: <22521@nixpkgs.nixlore.dev> <22521.patch.4cd7b284e8b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22521#discussion_r100322182
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspiro/default.nix b/pkgs/development/libraries/libspiro/default.nix
> @@ -0,0 +1,19 @@
> +{stdenv, autoreconfHook, autoconf, pkgconfig, fetchgit}:
> +
> +stdenv.mkDerivation rec {
> +  name = "libspiro";
> +  version = "20170128";
> +  src = fetchgit {

Does this rely on submodules? If not, source archives are strongly preferred. You can use `fetchFromGitHub` for convenience.
