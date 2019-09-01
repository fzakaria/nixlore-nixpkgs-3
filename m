From: "Kosyrev Serge" <serge.kosyrev@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.wsmatrix: new package
Date: Sun, 01 Sep 2019 10:58:11 +0000
Message-ID: <67876.patch.f6908f155b6f@nixpkgs.nixlore.dev>
In-Reply-To: <67876@nixpkgs.nixlore.dev>
References: <67876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67876/commits/f6908f155b6f2389339c295570c06ac03b6d6cbd
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/extensions/wsmatrix.nix | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/desktops/gnome-3/extensions/wsmatrix.nix

diff --git a/pkgs/desktops/gnome-3/extensions/wsmatrix.nix b/pkgs/desktops/gnome-3/extensions/wsmatrix.nix
new file mode 100644
index 000000000000..3ebb31835468
--- /dev/null
+++ b/pkgs/desktops/gnome-3/extensions/wsmatrix.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchFromGitHub, glib }:
+
+stdenv.mkDerivation rec {
+  name = "gnome-shell-wsmatrix-${version}";
+  version = "9543a73df7bac9476f8adeba9d7a14fdacb57b7d";
+
+  src = fetchFromGitHub {
+    owner = "mzur";
+    repo = "gnome-shell-wsmatrix";
+    rev = version;
+    sha256 = "0x5y91pj2pg25pq3a2p05lsyafyg950b4nc1zc5glmsc7s42zzkw";
+  };
+
+  buildInputs = [
+    glib
+  ];
+
+  buildPhase = ''
+    make schemas
+  '';
+
+  installPhase = ''
+    mkdir -p $out/share/gnome-shell/extensions
+    cp -r ${uuid} $out/share/gnome-shell/extensions/${uuid}
+  '';
+
+  uuid = "wsmatrix@martin.zurowietz.de";
+
+  meta = with stdenv.lib; {
+    description = "Arranges workspaces in a configurable grid";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ deepfire ];
+    homepage = https://github.com/mzur/gnome-shell-wsmatrix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c06d9aa50d4f..554b0bb4a613 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22650,6 +22650,7 @@ in
     timepp = callPackage ../desktops/gnome-3/extensions/timepp { };
     topicons-plus = callPackage ../desktops/gnome-3/extensions/topicons-plus { };
     window-corner-preview = callPackage ../desktops/gnome-3/extensions/window-corner-preview { };
+    wsmatrix = callPackage ../desktops/gnome-3/extensions/wsmatrix.nix { };
   };
 
   hsetroot = callPackage ../tools/X11/hsetroot { };
