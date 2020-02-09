From: "Daniel Schaefer" <git@danielschaefer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] guile-gcrypt: init at 0.2.1
Date: Sun, 09 Feb 2020 19:40:04 +0000
Message-ID: <79650.patch.6ba2a549024d@nixpkgs.nixlore.dev>
In-Reply-To: <79650@nixpkgs.nixlore.dev>
References: <79650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79650/commits/6ba2a549024d80d40b3708fb9fc6a69ac33c4e04
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../guile-modules/guile-gcrypt/default.nix    | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/guile-modules/guile-gcrypt/default.nix

diff --git a/pkgs/development/guile-modules/guile-gcrypt/default.nix b/pkgs/development/guile-modules/guile-gcrypt/default.nix
new file mode 100644
index 000000000000..69bf5d42a65a
--- /dev/null
+++ b/pkgs/development/guile-modules/guile-gcrypt/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchurl, autoreconfHook, pkgconfig, texinfo, guile, libgcrypt }:
+stdenv.mkDerivation rec {
+  pname = "guile-gcrypt";
+  version = "0.2.1";
+
+  src = fetchurl {
+    url = "https://notabug.org/cwebber/${pname}/archive/v${version}.tar.gz";
+    sha256 = "1qj1yw0kman984x584jjjxnjdhm0pwgp09iyn3b5rqajx7svpqcd";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkgconfig texinfo ];
+  buildInputs = [ guile libgcrypt ];
+
+  GUILE_AUTO_COMPILE = 0;
+
+  meta = with stdenv.lib; {
+    description = "Guile bindings to Libgcrypt";
+    longDescription = ''
+      Guile-Gcrypt provides modules for cryptographic hash functions,
+      message authentication codes (MAC), public-key cryptography, strong
+      randomness, and more. It is implemented using the foreign function
+      interface (FFI) of Guile.
+    '';
+    homepage = "https://notabug.org/cwebber/guile-gcrypt";
+    license = licenses.lgpl3Plus;
+    maintainers = with maintainers; [ johnazoidberg ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 55600e6cc16b..2d80424a9c87 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9560,6 +9560,8 @@ in
     inherit (gnome2) gnome_vfs libglade libgnome libgnomecanvas libgnomeui;
   };
 
+  guile-gcrypt = callPackage ../development/guile-modules/guile-gcrypt { };
+
   guile-lib = callPackage ../development/guile-modules/guile-lib { };
 
   guile-ncurses = callPackage ../development/guile-modules/guile-ncurses { };
