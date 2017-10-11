From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geoclue2: 2.4.3 -> 2.4.7 and add wrapGAppsHook
Date: Wed, 11 Oct 2017 13:06:21 +0000
Message-ID: <30314.rc144004153@nixpkgs.nixlore.dev>
In-Reply-To: <30314.patch.e1b74291bd21@nixpkgs.nixlore.dev>
References: <30314@nixpkgs.nixlore.dev> <30314.patch.e1b74291bd21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30314#discussion_r144004153
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geoclue/2.0.nix b/pkgs/development/libraries/geoclue/2.0.nix
> @@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = libintlOrEmpty ++
>     [ intltool glib json_glib libsoup geoip
> -     dbus dbus_glib avahi
> +     dbus dbus_glib avahi wrapGAppsHook

`wrapGAppsHook` should be moved to `nativeBuildInputs`. And while you are at it, can you also move `intltool` there?
