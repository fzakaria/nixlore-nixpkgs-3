From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce-timer-plugin: init at 1.6.0
Date: Thu, 09 Feb 2017 08:37:24 +0000
Message-ID: <22563.rc100253036@nixpkgs.nixlore.dev>
In-Reply-To: <22563.patch.9fc15ff90d80@nixpkgs.nixlore.dev>
References: <22563@nixpkgs.nixlore.dev> <22563.patch.9fc15ff90d80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22563#discussion_r100253036
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-timer-plugin.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-timer-plugin.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchurl, pkgconfig, intltool, libxfce4util, xfce4panel, libxfce4ui, libxfcegui4, xfconf, gtk}:
> +
> +with stdenv.lib;
> +stdenv.mkDerivation rec {
> +  p_name  = "xfce4-timer-plugin";

You have to reference the plugin somewhere. Otherwise it will not be picked up by travis.
