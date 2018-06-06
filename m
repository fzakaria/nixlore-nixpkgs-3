From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Wed, 06 Jun 2018 07:53:41 +0000
Message-ID: <41365.rc193322174@nixpkgs.nixlore.dev>
In-Reply-To: <41365.patch.d4e524320760@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev> <41365.patch.d4e524320760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365#discussion_r193322174
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/at-spi2-atk/default.nix b/pkgs/development/libraries/at-spi2-atk/default.nix
> @@ -1,24 +1,45 @@
> [...]
> +, dbus
> +, glib
> +, libxml2
> +
> +, gnome3 # Only to pass update script
> +}:
> +
> +with stdenv.lib;

This is not usually placed at the top of the expression. We generally want to narrow the scope as much as possible. Consider moving this back to `meta` attribute and using fully qualified name in the `src`.
