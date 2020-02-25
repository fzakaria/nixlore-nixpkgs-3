From: "Eric Dallo" <ericdallo06@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.hibernate-status: init at 1.5
Date: Tue, 25 Feb 2020 22:30:00 +0000
Message-ID: <81062.patch.bc2f5cfbf914@nixpkgs.nixlore.dev>
In-Reply-To: <81062@nixpkgs.nixlore.dev>
References: <81062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81062/commits/bc2f5cfbf91469d90f517d5ce32057af6a2524e7
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/hibernate-status/default.nix   | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/desktops/gnome-3/extensions/hibernate-status/default.nix

diff --git a/pkgs/desktops/gnome-3/extensions/hibernate-status/default.nix b/pkgs/desktops/gnome-3/extensions/hibernate-status/default.nix
new file mode 100644
index 000000000000..1817ed2dac2b
--- /dev/null
+++ b/pkgs/desktops/gnome-3/extensions/hibernate-status/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchFromGitHub, glib, gnome3 }:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-shell-extension-hibernate-status";
+  version = "1.5";
+
+  src = fetchFromGitHub {
+    owner = "arelange";
+    repo = "gnome-shell-extension-hibernate-status";
+    rev = "v${version}";
+    sha256 = "0418zcm9khgr7y5al51ffq0wbnajb8717589ci4207aaizgwipp8";
+  };
+
+  uuid = "hibernate-status@dromi";
+
+  nativeBuildInputs = [
+    glib
+  ];
+
+  buildPhase = ''
+    glib-compile-schemas --strict --targetdir=schemas/ schemas
+  '';
+
+  installPhase = ''
+    mkdir -p $out/share/gnome-shell/extensions/${uuid}
+    cp *.js $out/share/gnome-shell/extensions/${uuid}
+    cp -r schemas $out/share/gnome-shell/extensions/${uuid}
+    cp metadata.json $out/share/gnome-shell/extensions/${uuid}
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A hibernate/hybrid suspend button in status menu";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ ericdallo ];
+    platforms = gnome3.gnome-shell.meta.platforms;
+    homepage = https://github.com/arelange/gnome-shell-extension-hibernate-status;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ad721bb4a96..4b46e6571596 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23786,6 +23786,7 @@ in
     dash-to-panel = callPackage ../desktops/gnome-3/extensions/dash-to-panel { };
     drop-down-terminal = callPackage ../desktops/gnome-3/extensions/drop-down-terminal { };
     gsconnect = callPackage ../desktops/gnome-3/extensions/gsconnect { };
+    hibernate-status = callPackage ../desktops/gnome-3/extensions/hibernate-status { };
     icon-hider = callPackage ../desktops/gnome-3/extensions/icon-hider { };
     impatience = callPackage ../desktops/gnome-3/extensions/impatience.nix { };
     mpris-indicator-button = callPackage ../desktops/gnome-3/extensions/mpris-indicator-button { };
