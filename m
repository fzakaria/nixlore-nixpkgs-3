From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gstreamer 1.16.1
Date: Wed, 13 Nov 2019 23:25:07 +0000
Message-ID: <70690.rc346056790@nixpkgs.nixlore.dev>
In-Reply-To: <70690.patch.c14398f8717a@nixpkgs.nixlore.dev>
References: <70690@nixpkgs.nixlore.dev> <70690.patch.c14398f8717a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70690#discussion_r346056790
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnice/default.nix b/pkgs/development/libraries/libnice/default.nix
> @@ -21,34 +36,48 @@ stdenv.mkDerivation rec {
> [...]
> +    gst_all_1.gstreamer
> +    gst_all_1.gst-plugins-base
> +    gnutls
> +  ];
> +
> +  propagatedBuildInputs = [
> +    glib
> +    gupnp-igd

I'm seeing `gupnp-igd` in `Requires.private`.
