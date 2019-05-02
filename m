From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] add patchwork
Date: Thu, 02 May 2019 17:51:42 +0000
Message-ID: <59111.rc280529822@nixpkgs.nixlore.dev>
In-Reply-To: <59111.patch.fda89b28b528@nixpkgs.nixlore.dev>
References: <59111@nixpkgs.nixlore.dev> <59111.patch.fda89b28b528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59111#discussion_r280529822
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ssb/patchwork/default.nix b/pkgs/applications/networking/ssb/patchwork/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, appimage-run, fetchurl, runtimeShell, gsettings-desktop-schemas, gtk3, gobject-introspection, wrapGAppsHook }:
> +
> +let
> +  # latest version that runs without errors
> +  # https://github.com/ssbc/patchwork/issues/972
> +  version = "3.11.4";

Have you tried 3.11.5? The issue mentions 3.11.6 as being broken.
