From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: add GNOME Flashback sessions option
Date: Wed, 09 Jan 2019 17:16:47 +0000
Message-ID: <53695.rc246467501@nixpkgs.nixlore.dev>
In-Reply-To: <53695@nixpkgs.nixlore.dev>
References: <53695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53695#discussion_r246467501
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/gnome-flashback-session/default.nix b/pkgs/desktops/gnome-3/misc/gnome-flashback-session/default.nix
> @@ -0,0 +1,55 @@
> +{ stdenv, gnome3, bash, haskellPackages, glib, wrapGAppsHook }: { wmName, wmLabel, wmCommand }:
> +stdenv.mkDerivation {
> +  name = "gnome-flashback-${wmName}";
> +
> +  buildInputs = [ gnome3.gnome-flashback gnome3.gnome-panel bash glib ];
> +  nativeBuildInputs = [ wrapGAppsHook ];

I would move `wrapGAppsHook` to `gnome-flashback` package.
