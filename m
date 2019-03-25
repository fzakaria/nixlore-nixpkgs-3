From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evince: enable all backends
Date: Mon, 25 Mar 2019 21:45:22 +0000
Message-ID: <58277.rc268865222@nixpkgs.nixlore.dev>
In-Reply-To: <58277.rc268859549@nixpkgs.nixlore.dev>
References: <58277@nixpkgs.nixlore.dev> <58277.rc268859549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58277#discussion_r268865222
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/evince/default.nix b/pkgs/desktops/gnome-3/core/evince/default.nix
> @@ -66,13 +84,30 @@ stdenv.mkDerivation rec {
>      libsecret
>      librsvg
>      adwaita-icon-theme
> +    dbus

IIRC evince instances can be controlled via dbus, e.g. to move to a particular point in a document, like synctex.  There is also a check for dbus in the meson.build file, I only added it to buildInputs because the build failed otherwise.
