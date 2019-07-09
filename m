From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] foliate: init at 1.5.2
Date: Tue, 09 Jul 2019 17:32:34 +0000
Message-ID: <64536.patch.d200f311ded6@nixpkgs.nixlore.dev>
In-Reply-To: <64536@nixpkgs.nixlore.dev>
References: <64536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64536/commits/d200f311ded63c7e3f17cd5555b3cd93f6fb74b4
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/foliate/default.nix | 91 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 93 insertions(+)
 create mode 100644 pkgs/applications/office/foliate/default.nix

diff --git a/pkgs/applications/office/foliate/default.nix b/pkgs/applications/office/foliate/default.nix
new file mode 100644
index 000000000000..f80ef90eac7d
--- /dev/null
+++ b/pkgs/applications/office/foliate/default.nix
@@ -0,0 +1,91 @@
+{ stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, gettext
+, pkgconfig
+, python3
+, wrapGAppsHook
+, gobject-introspection
+, gjs
+, gtk3
+, gsettings-desktop-schemas
+, webkitgtk
+, gdk_pixbuf
+, glib
+, desktop-file-utils
+, hicolor-icon-theme /* setup hook */
+, cairo
+, libgee
+, pantheon /* granite */
+, libxml2
+, libarchive
+/*, hyphen */
+, dict
+}:
+
+stdenv.mkDerivation rec {
+  pname = "foliate";
+  version = "1.5.2";
+
+  # Fetch this from gnome mirror if/when available there instead!
+  src = fetchFromGitHub {
+    owner = "johnfactotum";
+    repo = pname;
+    rev = version;
+    sha256 = "0jf4vgrrpg0s2nkj8rfmnkqpbdhsdipgmwgyxhhh5yvg4i78frl5";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkgconfig
+    gettext
+    python3
+    desktop-file-utils
+    wrapGAppsHook
+    hicolor-icon-theme
+  ];
+  buildInputs = [
+    gdk_pixbuf
+    glib
+    gtk3
+    gjs
+    webkitgtk
+    gsettings-desktop-schemas
+    gobject-introspection
+    cairo
+    libgee
+    pantheon.granite
+    libxml2
+    libarchive
+    # TODO: Add once packaged, unclear how language packages best handled
+    # hyphen
+    dict # dictd for offline dictionary support
+  ];
+
+  doCheck = true;
+
+  postPatch = ''
+    chmod +x build-aux/meson/postinstall.py
+    patchShebangs build-aux/meson/postinstall.py
+  '';
+
+  # Kludge so gjs can find resources by using the unwrapped name
+  # Improvements/alternatives welcome, but this seems to work for now :/.
+  # See: https://github.com/NixOS/nixpkgs/issues/31168#issuecomment-341793501
+  postInstall = ''
+    sed -e $'2iimports.package._findEffectiveEntryPointName = () => \'com.github.johnfactotum.Foliate\' ' \
+      -i $out/bin/com.github.johnfactotum.Foliate
+
+    # Also, create alias for sane usage from commandline, sheesh:
+    ln -s $out/bin/com.github.johnfactotum.Foliate $out/bin/foliate
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Simple and modern GTK eBook reader";
+    homepage = "https://johnfactotum.github.io/foliate/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ dtzWill ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c68fea1cf5ae..4ae862a1662a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2997,6 +2997,8 @@ in
 
   flvstreamer = callPackage ../tools/networking/flvstreamer { };
 
+  foliate = callPackage ../applications/office/foliate { inherit (gnome3) gjs; };
+
   hmetis = pkgsi686Linux.callPackage ../applications/science/math/hmetis { };
 
   libbsd = callPackage ../development/libraries/libbsd { };
