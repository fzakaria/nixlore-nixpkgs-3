From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: add GNOME Flashback sessions option
Date: Mon, 21 Jan 2019 10:26:56 +0000
Message-ID: <53695.rc249394661@nixpkgs.nixlore.dev>
In-Reply-To: <53695.rc249315446@nixpkgs.nixlore.dev>
References: <53695@nixpkgs.nixlore.dev> <53695.rc249315446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53695#discussion_r249394661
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

That would work too, though I would prefer to minimize the number of patches. It is messy enough as is, and there are much more patches than other distros have:

https://git.archlinux.org/svntogit/community.git/tree/trunk?h=packages/gnome-screensaver
https://salsa.debian.org/gnome-team/gnome-screensaver/tree/debian/master/debian/patches
