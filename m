From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Tue, 05 Jun 2018 17:55:34 +0000
Message-ID: <41365.rc193165275@nixpkgs.nixlore.dev>
In-Reply-To: <41365.patch.d4e524320760@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev> <41365.patch.d4e524320760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365#discussion_r193165275
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/at-spi2-atk/default.nix b/pkgs/development/libraries/at-spi2-atk/default.nix
> @@ -1,24 +1,47 @@
> [...]
> +  nativeBuildInputs = [ removeReferencesTo meson ninja pkgconfig ];
> +  buildInputs = [ at-spi2-core atk dbus glib libxml2 ];
>  
> -  doCheck = false; # needs dbus daemon
> +  passthru = {
> +    updateScript = gnome3.updateScript {
> +      packageName = pName;
> +      versionPolicy = "none";

This line should probably be dropped, `at-spi2-atk` still seems to follow the default GNOME version policy of even stable releases.
