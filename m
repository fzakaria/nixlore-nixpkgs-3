From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdm: refactor to properly handle wayland sessions
Date: Mon, 06 Jan 2020 15:34:31 +0000
Message-ID: <76985.rc363344736@nixpkgs.nixlore.dev>
In-Reply-To: <76985.rc363241628@nixpkgs.nixlore.dev>
References: <76985@nixpkgs.nixlore.dev> <76985.rc363241628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76985#discussion_r363344736
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-session/default.nix b/pkgs/desktops/gnome-3/core/gnome-session/default.nix
> @@ -48,6 +50,14 @@ stdenv.mkDerivation rec {
>        --suffix XDG_DATA_DIRS : "$out/share:$GSETTINGS_SCHEMAS_PATH" \
>        --suffix XDG_DATA_DIRS : "${gnome3.gnome-shell}/share"\
>        --suffix XDG_CONFIG_DIRS : "${gnome3.gnome-settings-daemon}/etc/xdg"
> +  ''
> +  # We hide the GNOME sessions by default since gnome-session is a dependency of
> +  # GDM itself. If we do not hide them by default, it will show broken GNOME sessions
> +  # when GDM is enable without proper GNOME installation.
> +  + stdenv.lib.optionalString hiddenSessions ''

I have some code laying around, something like this should do it IIRC:
```diff
modified   pkgs/desktops/gnome-3/core/gnome-session/default.nix
@@ -6,6 +6,8 @@ stdenv.mkDerivation rec {
   pname = "gnome-session";
   version = "3.34.2";
 
+  outputs = ["out" "sessions"];
+
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-session/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
     sha256 = "1qgqp97f8k2zi2ydvhds14zsjzfj7cv521r6wx5sw0qacn0p7dwb";
@@ -39,6 +41,12 @@ stdenv.mkDerivation rec {
     patchShebangs meson_post_install.py
   '';
 
+  postInstall = ''
+    mkdir $sessions
+    moveToOutput share/wayland-sessions "$sessions"
+    moveToOutput share/xsessions "$sessions"
+  '';
+
   # `bin/gnome-session` will reset the environment when run in wayland, we
   # therefor wrap `libexec/gnome-session-binary` instead which is the actual
   # binary needing wrapping
```

> Xorg support is, as of early 2020

Right, with the X11 fallback I'm referring to the session gnome falls back to if it fails to launch through systemd (which is what happens with GDM without gnome3.enable). I see that wasn't very clear.

But yeah, I think just having another output is best, as the fallback might be useful.
