From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osmo: 0.2.14 -> 0.4.0
Date: Thu, 11 May 2017 07:52:31 +0000
Message-ID: <25622.rc115924896@nixpkgs.nixlore.dev>
In-Reply-To: <25622.patch.8244cd73e657@nixpkgs.nixlore.dev>
References: <25622@nixpkgs.nixlore.dev> <25622.patch.8244cd73e657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25622#discussion_r115924896
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/osmo/default.nix b/pkgs/applications/office/osmo/default.nix
> @@ -1,5 +1,5 @@
>  { stdenv, fetchurl, pkgconfig, gtk3, libxml2, gettext, libical, libnotify
> -, libarchive, gtkspell3, webkitgtk, libgringotts, gsettings_desktop_schemas }:
> +, libarchive, gtkspell3, webkitgtk, libgringotts, wrapGAppsHook }:

the full `gsettings_desktop_schemas` is actually not required. `wrapGAppsHook` does all the magic needed for gtk3.
