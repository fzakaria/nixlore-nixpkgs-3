From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: add GNOME Flashback sessions option
Date: Mon, 21 Jan 2019 09:25:31 +0000
Message-ID: <53695.rc249373936@nixpkgs.nixlore.dev>
In-Reply-To: <53695.rc249315446@nixpkgs.nixlore.dev>
References: <53695@nixpkgs.nixlore.dev> <53695.rc249315446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53695#discussion_r249373936
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/gnome-screensaver/fix-dbus-service-dir.patch b/pkgs/desktops/gnome-3/misc/gnome-screensaver/fix-dbus-service-dir.patch
> @@ -0,0 +1,11 @@
> +--- a/configure.ac  2019-01-20 20:28:01.309231507 +0100
> ++++ b/configure.ac  2019-01-20 20:31:54.927978927 +0100
> +@@ -137,7 +137,7 @@
> + 
> + # Find out where the session service file goes
> + # The sad sed hack is recomended by section 27.10 of the automake manual.
> +-DBUS_SESSION_SERVICE_DIR=`pkg-config --variable session_bus_services_dir dbus-1 | sed -e 's,/usr/share,${datarootdir},g'`
> ++DBUS_SESSION_SERVICE_DIR=${datarootdir}/dbus-1/services

The sed hack will not do anything on Nix, as we do not use `/usr/share` prefix. Instead, we can override the path returned by `pkg-config --variable session_bus_services_dir dbus-1` using the aforementioned environment variable, avoiding the need to patch the configure script.
