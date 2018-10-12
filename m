From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpgtk: init at 5.7.4
Date: Fri, 12 Oct 2018 15:04:13 +0000
Message-ID: <48270.rc224816374@nixpkgs.nixlore.dev>
In-Reply-To: <48270.patch.5d53675c2fa5@nixpkgs.nixlore.dev>
References: <48270@nixpkgs.nixlore.dev> <48270.patch.5d53675c2fa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48270#discussion_r224816374
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/wpgtk/default.nix b/pkgs/tools/X11/wpgtk/default.nix
> @@ -0,0 +1,49 @@
> +{ stdenv, python3, python36Packages, fetchFromGitHub, pywal, feh, libxslt, imagemagick,
> +  gobjectIntrospection, gtk3, wrapGAppsHook, gnome3 }:
> +
> +python36Packages.buildPythonApplication rec {
> +  name = "${pname}-${version}";

This line can be removed. Packages built with `buildPythonApplication` do this by default.
