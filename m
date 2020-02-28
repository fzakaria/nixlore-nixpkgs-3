From: "Bram Hoendervangers" <bram.hoendervangers@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] swaylock-effects: init at 1.6.0
Date: Fri, 28 Feb 2020 17:12:04 +0000
Message-ID: <81306.patch.2eeb537d9850@nixpkgs.nixlore.dev>
In-Reply-To: <81306@nixpkgs.nixlore.dev>
References: <81306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81306/commits/2eeb537d98500fad0904c2c3e08810a152feb3c0
X-GitHub-Login: bram209
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/sway/lock-effects.nix     | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/window-managers/sway/lock-effects.nix

diff --git a/pkgs/applications/window-managers/sway/lock-effects.nix b/pkgs/applications/window-managers/sway/lock-effects.nix
new file mode 100644
index 000000000000..a335406fb8c0
--- /dev/null
+++ b/pkgs/applications/window-managers/sway/lock-effects.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchFromGitHub
+, meson, ninja, pkgconfig, scdoc
+, wayland, wayland-protocols, libxkbcommon, cairo, gdk-pixbuf, pam
+}:
+
+stdenv.mkDerivation rec {
+  pname = "swaylock-effects";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "mortie";
+    repo = "swaylock-effects";
+    rev = "v${version}";
+    sha256 = "11nap4xylq48pv7qaqxdcz3lbb2hyki8r996rzfzpw467mkxhsr5";
+  };
+
+  nativeBuildInputs = [ meson ninja pkgconfig scdoc ];
+  buildInputs = [ wayland wayland-protocols libxkbcommon cairo gdk-pixbuf pam ];
+
+  mesonFlags = [
+    "-Dpam=enabled" "-Dgdk-pixbuf=enabled" "-Dman-pages=enabled"
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Screen locker with effects for Wayland";
+    longDescription = ''
+      swaylock-effects is a screen locking utility with built-in screenshots
+      and image manipulation effects for Wayland compositors.
+    '';
+    homepage = "https://github.com/mortie/swaylock-effects";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ bram209 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1d8b08c97b03..04ec2bfc8566 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19710,6 +19710,8 @@ in
   swayidle = callPackage ../applications/window-managers/sway/idle.nix { };
   swaylock = callPackage ../applications/window-managers/sway/lock.nix { };
 
+  swaylock-effects = callPackage ../applications/window-managers/sway/lock-effects.nix { };
+
   swaylock-fancy = callPackage ../applications/window-managers/sway/lock-fancy.nix { };
 
   waybar = callPackage ../applications/misc/waybar {
