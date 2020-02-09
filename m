From: "Daniel Schaefer" <git@danielschaefer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] guile-json: init at 3.3.0
Date: Sun, 09 Feb 2020 19:40:05 +0000
Message-ID: <79650.patch.9b5e0c5e6357@nixpkgs.nixlore.dev>
In-Reply-To: <79650@nixpkgs.nixlore.dev>
References: <79650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79650/commits/9b5e0c5e6357803a5ea6be6c3a3941237321e6d1
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../guile-modules/guile-json/default.nix      | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/guile-modules/guile-json/default.nix

diff --git a/pkgs/development/guile-modules/guile-json/default.nix b/pkgs/development/guile-modules/guile-json/default.nix
new file mode 100644
index 000000000000..87423ef1886e
--- /dev/null
+++ b/pkgs/development/guile-modules/guile-json/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchurl, autoreconfHook, pkgconfig, guile }:
+stdenv.mkDerivation rec {
+  pname = "guile-json";
+  version = "3.3.0";
+
+  src = fetchurl {
+    url = "mirror://savannah/${pname}/${pname}-${version}.tar.gz";
+    sha256 = "0gbqiii8yl5vg5d2gf8j6pd1wwy9c37sxpdvv94rqnnp11rkbdyf";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkgconfig ];
+  buildInputs = [ guile ];
+
+  meta = with stdenv.lib; {
+    description = "JSON module for Guile";
+    longDescription = ''
+      - Strictly complies to http://json.org specification.
+      - Build JSON documents programmatically via macros.
+      - Unicode support for strings.
+      - Allows JSON pretty printing.
+    '';
+    homepage = "https://savannah.nongnu.org/projects/guile-json/";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ johnazoidberg ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2d80424a9c87..6a90ee4b8bc3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9564,6 +9564,8 @@ in
 
   guile-lib = callPackage ../development/guile-modules/guile-lib { };
 
+  guile-json = callPackage ../development/guile-modules/guile-json { };
+
   guile-ncurses = callPackage ../development/guile-modules/guile-ncurses { };
 
   guile-opengl = callPackage ../development/guile-modules/guile-opengl { };
