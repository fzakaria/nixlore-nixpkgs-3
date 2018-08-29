From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vanubi: remove
Date: Wed, 29 Aug 2018 10:36:50 +0000
Message-ID: <45741.patch.cbdcf6b4db2e@nixpkgs.nixlore.dev>
In-Reply-To: <45741@nixpkgs.nixlore.dev>
References: <45741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45741/commits/cbdcf6b4db2e94438fcb54a7394fa31e31502faf
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vanubi/default.nix | 29 --------------------
 pkgs/top-level/all-packages.nix              |  2 --
 2 files changed, 31 deletions(-)
 delete mode 100644 pkgs/applications/editors/vanubi/default.nix

diff --git a/pkgs/applications/editors/vanubi/default.nix b/pkgs/applications/editors/vanubi/default.nix
deleted file mode 100644
index 98f45f6be02d..000000000000
--- a/pkgs/applications/editors/vanubi/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, vala_0_28, which, autoconf, automake
-, libtool, glib, gtk3, gnome3, libwnck3, asciidoc, python3Packages }:
-
-stdenv.mkDerivation rec {
-  name = "vanubi-${version}";
-  version = "0.0.16";
-
-  src = fetchurl {
-    url = "https://github.com/vanubi/vanubi/archive/v${version}.tar.gz";
-    sha256 = "145zxgaky5bcq5bxm4z7h0pvviq7k1nrgnf40q6nax6ik616ybjq";
-  };
-
-  nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ vala_0_28 which autoconf automake
-                  libtool glib gtk3 libwnck3 asciidoc
-                  gnome3.gtksourceview gnome3.vte_290 python3Packages.pygments ];
-
-  configureScript = "./autogen.sh";
-
-  enableParallelBuilding = true;
-
-  meta = with stdenv.lib; {
-    homepage = http://vanubi.github.io/vanubi;
-    description = "Programming editor for GTK+ inspired by Emacs";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.lethalman ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 168c4a61c995..a62df36eba3c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18921,8 +18921,6 @@ with pkgs;
 
   valentina = libsForQt5.callPackage ../applications/misc/valentina { };
 
-  vanubi = callPackage ../applications/editors/vanubi { };
-
   vbindiff = callPackage ../applications/editors/vbindiff { };
 
   vcprompt = callPackage ../applications/version-management/vcprompt { };
