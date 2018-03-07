From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions.system-monitor: fix this package and upgrade to v33
Date: Wed, 07 Mar 2018 17:30:59 +0000
Message-ID: <36410.rc172921758@nixpkgs.nixlore.dev>
In-Reply-To: <36410.patch.a180a52dd330@nixpkgs.nixlore.dev>
References: <36410@nixpkgs.nixlore.dev> <36410.patch.a180a52dd330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36410#discussion_r172921758
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/system-monitor/default.nix b/pkgs/desktops/gnome-3/extensions/system-monitor/default.nix
> @@ -1,34 +1,41 @@
> [...]
> +# This package needs the following configuration in configuration.nix:
> +# services.xserver.desktopManager.gnome3.sessionPath = [ pkgs.libgtop pkgs.glib_networking ];
> +{ config, stdenv, fetchFromGitHub, glib, glib_networking, libgtop, pkgs }:
>  
>  stdenv.mkDerivation rec {
>    name = "gnome-shell-system-monitor-${version}";
> -  version = "8b31f070e9e59109d729661ced313d6a63e31787";
> +  version = "v33";

For Nix to understand the version, it must start with a number. (Change this one to "33" and set ```rev = "v${version}";``` below.)
