From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Wed, 06 Jun 2018 08:01:13 +0000
Message-ID: <41365.rc193324123@nixpkgs.nixlore.dev>
In-Reply-To: <41365.patch.a381349ad82d@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev> <41365.patch.a381349ad82d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365#discussion_r193324123
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/at-spi2-core/default.nix b/pkgs/development/libraries/at-spi2-core/default.nix
> @@ -1,31 +1,49 @@
> [...]
> +, libX11
> +, libXtst # at-spi2-core can be build without X support, but due it is a client-side library, GUI-less usage is a very rare case
> +, libXi
> +
> +, gnome3 # Only to pass update script
> +}:
> +
> +with stdenv.lib;

ditto
