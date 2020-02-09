From: "Daniel Schaefer" <git@danielschaefer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] guile-sqlite3: init at 0.1.0
Date: Sun, 09 Feb 2020 19:40:02 +0000
Message-ID: <79650.patch.99854c0075d7@nixpkgs.nixlore.dev>
In-Reply-To: <79650@nixpkgs.nixlore.dev>
References: <79650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79650/commits/99854c0075d7edd5b26e60125237f787645b5154
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../guile-modules/guile-sqlite3/default.nix   | 21 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/guile-modules/guile-sqlite3/default.nix

diff --git a/pkgs/development/guile-modules/guile-sqlite3/default.nix b/pkgs/development/guile-modules/guile-sqlite3/default.nix
new file mode 100644
index 000000000000..e8a58df40fa1
--- /dev/null
+++ b/pkgs/development/guile-modules/guile-sqlite3/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, fetchurl, autoreconfHook, pkgconfig, guile, sqlite }:
+stdenv.mkDerivation rec {
+  pname = "guile-sqlite3";
+  version = "0.1.0";
+
+  src = fetchurl {
+    url = "https://notabug.org/${pname}/${pname}/archive/v${version}.tar.gz";
+    sha256 = "1s9gmj72vszn999c82vnq0vic7ly4wcg8lz1qcfmhgk9pihcs0bm";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkgconfig ];
+  buildInputs = [ guile sqlite ];
+
+  meta = with stdenv.lib; {
+    description = "Guile bindings to SQLite3";
+    homepage = "https://notabug.org/guile-sqlite3/guile-sqlite3";
+    license = with licenses; [ gpl3Plus lgpl3Plus ];
+    maintainers = with maintainers; [ johnazoidberg ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab9876fe3941..f83ffc7197e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9572,6 +9572,8 @@ in
 
   guile-sdl2 = callPackage ../development/guile-modules/guile-sdl2 { };
 
+  guile-sqlite3 = callPackage ../development/guile-modules/guile-sqlite3 { };
+
   guile-xcb = callPackage ../development/guile-modules/guile-xcb {
     guile = guile_2_0;
   };
