From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Wed, 06 Jun 2018 08:04:01 +0000
Message-ID: <41365.rc193324829@nixpkgs.nixlore.dev>
In-Reply-To: <41365.patch.1d84ebc32519@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev> <41365.patch.1d84ebc32519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365#discussion_r193324829
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fribidi/default.nix b/pkgs/development/libraries/fribidi/default.nix
> @@ -1,21 +1,29 @@
> [...]
> -  nativeBuildInputs = [ autoreconfHook pkgconfig ];
> -
> -  # Configure script checks for glib, but it is only used for tests.
> +  nativeBuildInputs = [ removeReferencesTo meson ninja pkgconfig ];
>  
> -  outputs = [ "out" "devdoc" ];
> +  # FIXME: 2016-06-01 v1.0.3: On new release please permit docs generation when
> +  # https://github.com/fribidi/fribidi/issues/79 meson can build without c2man

The pull request has been now merged. Could you add https://github.com/fribidi/fribidi/commit/a465eef7af30217e339eb50947d3256a95cef78e.patch to patches and re-add `devdoc` to outputs?
