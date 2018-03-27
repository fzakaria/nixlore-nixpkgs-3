From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon-terminal: fixes "Using the 'memory' GSettings backend" issue
Date: Tue, 27 Mar 2018 12:46:09 +0000
Message-ID: <37896.rc177409903@nixpkgs.nixlore.dev>
In-Reply-To: <37896.rc177258760@nixpkgs.nixlore.dev>
References: <37896@nixpkgs.nixlore.dev> <37896.rc177258760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37896#discussion_r177409903
X-GitHub-Login: davidak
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

changed and tested.
