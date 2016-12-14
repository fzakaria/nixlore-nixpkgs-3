From: "Joris" <joris.guyonvarch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffcast: init at 2.5.0
Date: Wed, 14 Dec 2016 11:45:34 +0000
Message-ID: <21141.patch.7dc1caeb59ff@nixpkgs.nixlore.dev>
In-Reply-To: <21141@nixpkgs.nixlore.dev>
References: <21141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21141/commits/7dc1caeb59ff65aa45c23463a452c28b391846d5
X-GitHub-Login: guyonvarch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix               |  1 +
 pkgs/tools/X11/ffcast/default.nix | 32 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 3 files changed, 35 insertions(+)
 create mode 100644 pkgs/tools/X11/ffcast/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 664c50dd5794..a1a61f97e299 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -188,6 +188,7 @@
   gridaphobe = "Eric Seidel <eric@seidel.io>";
   guibert = "David Guibert <david.guibert@gmail.com>";
   guillaumekoenig = "Guillaume Koenig <guillaume.edward.koenig@gmail.com>";
+  guyonvarch = "Joris Guyonvarch <joris@guyonvarch.me>";
   hakuch = "Jesse Haber-Kucharsky <hakuch@gmail.com>";
   havvy = "Ryan Scheel <ryan.havvy@gmail.com>";
   hbunke = "Hendrik Bunke <bunke.hendrik@gmail.com>";
diff --git a/pkgs/tools/X11/ffcast/default.nix b/pkgs/tools/X11/ffcast/default.nix
new file mode 100644
index 000000000000..936805ed17ca
--- /dev/null
+++ b/pkgs/tools/X11/ffcast/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchgit, autoconf, automake, perl, libX11 }:
+
+stdenv.mkDerivation rec {
+  name = "ffcast-${version}";
+  version = "2.5.0";
+  rev = "7c3bf681e7ca9b242e55dbf0c07856ed994d94e9";
+
+  src = fetchgit {
+    url = https://github.com/lolilolicon/FFcast;
+    sha256 = "1s1y6rqjq126jvdzc75wz20szisbz8h8fkphlwxcxzl9xll17akj";
+  };
+
+  buildInputs = [ autoconf automake perl libX11 ];
+
+  preConfigure = ''
+    ./bootstrap
+  '';
+
+  configureFlags = [ "--enable-xrectsel" ];
+
+  postBuild = ''
+    make DESTDIR="$out" install
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Run commands on rectangular screen regions";
+    homepage = https://github.com/lolilolicon/FFcast;
+    license = licenses.gpl3;
+    maintainers = [ maintainers.guyonvarch ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f1882397933b..48cf5d105bd0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6958,6 +6958,8 @@ in
 
   fcgi = callPackage ../development/libraries/fcgi { };
 
+  ffcast = callPackage ../tools/X11/ffcast { };
+
   fflas-ffpack = callPackage ../development/libraries/fflas-ffpack {};
   fflas-ffpack_1 = callPackage ../development/libraries/fflas-ffpack/1.nix {};
 
