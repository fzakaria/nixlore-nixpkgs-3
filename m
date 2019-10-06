From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surf: add run-time dependencies to PATH
Date: Sun, 06 Oct 2019 07:33:14 +0000
Message-ID: <70502.rc331775178@nixpkgs.nixlore.dev>
In-Reply-To: <70502.patch.8a0c8b308572@nixpkgs.nixlore.dev>
References: <70502@nixpkgs.nixlore.dev> <70502.patch.8a0c8b308572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70502#discussion_r331775178
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/surf/default.nix b/pkgs/applications/networking/browsers/surf/default.nix
> @@ -14,12 +15,21 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ pkgconfig wrapGAppsHook ];
> -  buildInputs = [ glib glib-networking gsettings-desktop-schemas gtk libsoup webkitgtk ];
> +  buildInputs = [ glib glib-networking gsettings-desktop-schemas gtk libsoup

`makeWrapper` belongs in native build inputs
