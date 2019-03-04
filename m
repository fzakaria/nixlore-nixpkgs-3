From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udiskie: fix build
Date: Mon, 04 Mar 2019 06:46:36 +0000
Message-ID: <56783.rc261937090@nixpkgs.nixlore.dev>
In-Reply-To: <56783.rc261887048@nixpkgs.nixlore.dev>
References: <56783@nixpkgs.nixlore.dev> <56783.rc261887048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56783#discussion_r261937090
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/udiskie/default.nix b/pkgs/applications/misc/udiskie/default.nix
> @@ -18,16 +15,27 @@ buildPythonApplication rec {
> [...]
> +    gobject-introspection
>      wrapGAppsHook
> +  ];
> +
> +  buildInputs = [
> +    hicolor-icon-theme
>      librsvg              # required for loading svg icons (udiskie uses svg icons)
> +    gobject-introspection

Weird, I would expect setup hooks to work front `nativeBuildInputs` even with `strictDeps`.
