From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon-terminal: fixes "Using the 'memory' GSettings backend" issue
Date: Mon, 26 Mar 2018 22:49:54 +0000
Message-ID: <37896.rc177258760@nixpkgs.nixlore.dev>
In-Reply-To: <37896.patch.64340f42c1a1@nixpkgs.nixlore.dev>
References: <37896@nixpkgs.nixlore.dev> <37896.patch.64340f42c1a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37896#discussion_r177258760
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/apps/pantheon-terminal/default.nix b/pkgs/desktops/pantheon/apps/pantheon-terminal/default.nix
> @@ -9,25 +9,14 @@ stdenv.mkDerivation rec {
> [...]
> +    perl cmake vala_0_38 pkgconfig
>      # For setup hook
>      gobjectIntrospection
>    ];
>    buildInputs = with gnome3; [
>      glib gtk3 granite libnotify gettext vte_290 libgee
> -    gsettings-desktop-schemas defaultIconTheme
> +    gsettings-desktop-schemas defaultIconTheme wrapGAppsHook

It should go to `nativeBuildInputs`.
