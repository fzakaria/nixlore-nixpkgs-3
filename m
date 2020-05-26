From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libayatana-appindicator: init at 0.5.4 libayatana-indicator: init at 0.6.3 ayatana-ido: init at 0.4.90
Date: Tue, 26 May 2020 16:59:57 +0000
Message-ID: <88783.rc430567888@nixpkgs.nixlore.dev>
In-Reply-To: <88783.patch.0f5317a7e0d2@nixpkgs.nixlore.dev>
References: <88783@nixpkgs.nixlore.dev> <88783.patch.0f5317a7e0d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88783#discussion_r430567888
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libayatana-appindicator/default.nix b/pkgs/development/libraries/libayatana-appindicator/default.nix
> @@ -0,0 +1,49 @@
> +{ stdenv, fetchFromGitHub, lib
> +, pkgconfig, autoreconfHook , gtk-doc
> +, gtkVersion ? "3"

Typically this is done with something like `withGtk3 ? true` -- `if withGtk3 then gtk3 else gtk2` and similar logic. This prevents the need to check `gtkVersion == "3"` and `gtkVersion == "2"`, and also handles the case of somebody specifying `gtkVersion = "1"` (because there's no way to do that with `withGtk3` -- it's either 2 or 3).

Same with the other files.
