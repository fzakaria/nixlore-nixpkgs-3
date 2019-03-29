From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscrabble: init at unstable-2019-03-11
Date: Fri, 29 Mar 2019 23:43:38 +0000
Message-ID: <44505.rc270600987@nixpkgs.nixlore.dev>
In-Reply-To: <44505.patch.0e893ff3d55e@nixpkgs.nixlore.dev>
References: <44505@nixpkgs.nixlore.dev> <44505.patch.0e893ff3d55e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44505#discussion_r270600987
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gscrabble/default.nix b/pkgs/games/gscrabble/default.nix
> @@ -0,0 +1,46 @@
> +{ stdenv, buildPythonApplication, fetchFromGitHub
> +, gtk3, gobject-introspection, wrapGAppsHook, gst_all_1
> +, python3, gnome3, hicolor-icon-theme }:
> +
> +with python3.pkgs; buildPythonApplication rec {

I personally find this `with python3.pkgs` a bit too far up to miss - I'd add it to each `*Inputs` list instead.
