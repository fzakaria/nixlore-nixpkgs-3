From: "davidak" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elementary-xfce-icon-theme: init at 2017-11-28
Date: Sat, 16 Dec 2017 21:20:28 +0000
Message-ID: <32745.patch.9833b918c7e4@nixpkgs.nixlore.dev>
In-Reply-To: <32745@nixpkgs.nixlore.dev>
References: <32745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32745/commits/9833b918c7e4bc20e30810dfc662aba24431483a
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elementary-xfce-icon-theme/default.nix    | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/data/icons/elementary-xfce-icon-theme/default.nix

diff --git a/pkgs/data/icons/elementary-xfce-icon-theme/default.nix b/pkgs/data/icons/elementary-xfce-icon-theme/default.nix
new file mode 100644
index 000000000000..9ff54d5d64d5
--- /dev/null
+++ b/pkgs/data/icons/elementary-xfce-icon-theme/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchFromGitHub, gtk3, hicolor_icon_theme }:
+
+stdenv.mkDerivation rec {
+  name = "elementary-xfce-icon-theme-${version}";
+  version = "2017-11-28";
+
+  src = fetchFromGitHub {
+    owner = "shimmerproject";
+    repo = "elementary-xfce";
+    rev = "b5cc6f044ed24e388ed2fffed1d02f43ce76f5e6";
+    sha256 = "15n28f2pw8b0y5pi8ydahg31v6hhh7zvpvymi8jaafdc9bn18z3y";
+  };
+
+  # fallback icon theme
+  propagatedBuildInputs = [ hicolor_icon_theme ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    install -dm 755 $out/share/icons
+    cp -dr --no-preserve='ownership' elementary-xfce{,-dark,-darker,-darkest} $out/share/icons/
+  '';
+
+  postInstall = ''
+    for icons in "$out"/share/icons/*; do
+      "${gtk3.out}/bin/gtk-update-icon-cache" "$icons"
+    done
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Elementary icons for Xfce and other Gtk+ desktops like Gnome3";
+    homepage = https://github.com/shimmerproject/elementary-xfce;
+    license = licenses.gpl2;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ davidak ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 19026f475257..b5ce0320cd27 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1051,6 +1051,8 @@ with pkgs;
 
   elementary-icon-theme = callPackage ../data/icons/elementary-icon-theme { };
 
+  elementary-xfce-icon-theme = callPackage ../data/icons/elementary-xfce-icon-theme { };
+
   elm-github-install = callPackage ../tools/package-management/elm-github-install { };
 
   emby = callPackage ../servers/emby { };
