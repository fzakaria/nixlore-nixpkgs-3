From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] kicad: cleanup, fix and update
Date: Wed, 04 Dec 2019 10:08:18 +0000
Message-ID: <74259.rc353651261@nixpkgs.nixlore.dev>
In-Reply-To: <74259.patch.e4786f3a1c75@nixpkgs.nixlore.dev>
References: <74259@nixpkgs.nixlore.dev> <74259.patch.e4786f3a1c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74259#discussion_r353651261
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -1,11 +1,15 @@
> [...]
> -, doxygen, pcre, libpthreadstubs, libXdmcp
> -, wrapGAppsHook
> +, doxygen, pcre, libpthreadstubs, libXdmcp, makeWrapper, gnome3
> +, gsettings-desktop-schemas, librsvg, hicolor-icon-theme, lndir, cups
> +, fetchpatch
> +
>  , oceSupport ? true, opencascade
> +, withOCCT ? false, opencascade-occt

OCCT should probably be the default (instead of OCE) unless there are good reasons for it, since OCCT is the newer version.
