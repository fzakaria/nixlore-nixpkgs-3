From: "Phil Scott" <mail@mtop.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] angband: init at version 4.0.5
Date: Sat, 30 Apr 2016 19:55:33 +0000
Message-ID: <15121.patch.9a609dbc14ee@nixpkgs.nixlore.dev>
In-Reply-To: <15121@nixpkgs.nixlore.dev>
References: <15121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15121/commits/9a609dbc14ee8b0e82cb91086455f818d98a29a5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/angband/default.nix  | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/games/angband/default.nix

diff --git a/pkgs/games/angband/default.nix b/pkgs/games/angband/default.nix
new file mode 100644
index 000000000000..5a026099076f
--- /dev/null
+++ b/pkgs/games/angband/default.nix
@@ -0,0 +1,23 @@
+{stdenv, fetchFromGitHub, autoconf, automake, ncurses }:
+
+stdenv.mkDerivation rec {
+  version = "4.0.5";
+  name = "angband-${version}";
+  src = fetchFromGitHub {
+    owner = "angband";
+    repo = "angband";
+    rev = version;
+    sha256 = "1l7ybqmsxpsijm7iqiqjpa7lhjafxml743q4crxn8wnwrbjzbi86";
+      };
+  buildInputs = [ autoconf automake ncurses ];
+  configurePhase = ''
+    ./autogen.sh
+    ./configure --prefix=$out --bindir=$out/bin --disable-x11
+  '';
+  meta = {
+    homepage = "http://rephial.org/";
+    description = "Angband (classic rogue-like game)";
+    maintainers = [ stdenv.lib.maintainers.chattered  ];
+    license = stdenv.lib.licenses.gpl2;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fc5b11fdbd35..e1bcdfd80897 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14676,6 +14676,8 @@ in
 
   andyetitmoves = if stdenv.isLinux then callPackage ../games/andyetitmoves {} else null;
 
+  angband = callPackage ../games/angband { };
+
   anki = callPackage ../games/anki {
     inherit (pythonPackages) wrapPython pysqlite sqlalchemy pyaudio beautifulsoup httplib2 matplotlib;
   };
