From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequeler: 0.5.4 -> 0.5.5
Date: Sun, 10 Jun 2018 20:13:53 +0000
Message-ID: <41785.rc194269031@nixpkgs.nixlore.dev>
In-Reply-To: <41785.patch.530b287d6d95@nixpkgs.nixlore.dev>
References: <41785@nixpkgs.nixlore.dev> <41785.patch.530b287d6d95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41785#discussion_r194269031
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sequeler/default.nix b/pkgs/applications/misc/sequeler/default.nix
> @@ -17,12 +18,18 @@ in stdenv.mkDerivation rec {
> [...]
> +  nativeBuildInputs = [ meson ninja pkgconfig vala gobjectIntrospection gettext wrapGAppsHook ];
>  
> -  buildInputs = [ gtk3 glib granite libgee sqlGda gtksourceview libxml2 ];
> +  buildInputs = [ gtk3 glib granite libgee sqlGda gtksourceview libxml2 libsecret ];
> +
> +  postPatch = ''
> +    # /usr/bin/env is not available in the sandbox, and patchShebangs ignores it
> +    substituteInPlace /build/source/meson/post_install.py                      \

patchShebangs definitely works with env
