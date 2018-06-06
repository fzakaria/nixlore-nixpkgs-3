From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Wed, 06 Jun 2018 22:24:26 +0000
Message-ID: <41365.rc193578209@nixpkgs.nixlore.dev>
In-Reply-To: <41365.rc193574262@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev> <41365.rc193574262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365#discussion_r193578209
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/at-spi2-core/default.nix b/pkgs/development/libraries/at-spi2-core/default.nix
> @@ -1,31 +1,47 @@
> [...]
> -  # ToDo: on non-NixOS we create a symlink from there?
> -  configureFlags = "--with-dbus-daemondir=/run/current-system/sw/bin/";
> -
> -  doCheck = false; # needs dbus daemon
> +  passthru = {
> +    updateScript = gnome3.updateScript {
> +      packageName = pname;
> +      versionPolicy = "none";

Note: `at-spi2-atk` is version `2.26.2`, while *this (`at-spi2-core`) is `2.28.0` version.
