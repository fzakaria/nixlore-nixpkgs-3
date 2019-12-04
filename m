From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] kicad: cleanup, fix and update
Date: Wed, 04 Dec 2019 19:55:13 +0000
Message-ID: <74259.rc353950981@nixpkgs.nixlore.dev>
In-Reply-To: <74259.rc353651261@nixpkgs.nixlore.dev>
References: <74259@nixpkgs.nixlore.dev> <74259.rc353651261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74259#discussion_r353950981
X-GitHub-Login: evils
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

OCE does seem outdated...
i was going with OCE because this package used it before i touched it, and KiCad uses it by default
the only reason i added OCCT is because OCE fails to build on aarch64
going by [this](https://forum.freecadweb.org/viewtopic.php?t=12920#p103483), i'm probably going to switch it all over to OCCT, unless i hear from their IRC

additionally, [this](https://lists.launchpad.net/kicad-developers/msg42691.html) states that OCC is now the default for kicad
