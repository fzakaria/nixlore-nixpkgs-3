From: "Tony Olagbaiye" <me@fron.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] guile-json: init at 3.3.0
Date: Wed, 01 Apr 2020 17:07:43 +0000
Message-ID: <84004.patch.79ccc0a546ae@nixpkgs.nixlore.dev>
In-Reply-To: <84004@nixpkgs.nixlore.dev>
References: <84004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84004/commits/79ccc0a546ae4b8ff282929cabcea5a5a27ff66a
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../guile-modules/guile-json/default.nix      | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/guile-modules/guile-json/default.nix

diff --git a/pkgs/development/guile-modules/guile-json/default.nix b/pkgs/development/guile-modules/guile-json/default.nix
new file mode 100644
index 000000000000..9db69d2659d6
--- /dev/null
+++ b/pkgs/development/guile-modules/guile-json/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchurl, guile, texinfo, pkg-config }:
+
+assert stdenv.cc.isGNU;
+
+stdenv.mkDerivation rec {
+  pname = "guile-json";
+  version = "3.3.0";
+
+  src = fetchurl {
+    url = "mirror://savannah/guile-json/${pname}-${version}.tar.gz";
+    sha256 = "0gbqiii8yl5vg5d2gf8j6pd1wwy9c37sxpdvv94rqnnp11rkbdyf";
+  };
+
+  postConfigure = ''
+    sed -i '/moddir\s*=/s%=.*%=''${out}/share/guile/site%' Makefile;
+    sed -i '/objdir\s*=/s%=.*%=''${out}/share/guile/ccache%' Makefile;
+    sed -i '/moddir\s*=/s%=.*%=''${out}/share/guile/site/json%' json/Makefile;
+    sed -i '/objdir\s*=/s%=.*%=''${out}/share/guile/ccache/json%' json/Makefile;
+  '';
+
+  nativeBuildInputs = [ pkg-config texinfo ];
+  buildInputs = [ guile ];
+
+  meta = with stdenv.lib; {
+    description = "JSON Bindings for GNU Guile";
+    homepage = "https://savannah.nongnu.org/projects/guile-json";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ bqv ];
+    platforms = platforms.all;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 24b8b2680cbb..7bbe799419ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9706,6 +9706,8 @@ in
     inherit (gnome2) gnome_vfs libglade libgnome libgnomecanvas libgnomeui;
   };
 
+  guile-json = callPackage ../development/guile-modules/guile-json { };
+
   guile-lib = callPackage ../development/guile-modules/guile-lib { };
 
   guile-ncurses = callPackage ../development/guile-modules/guile-ncurses { };
