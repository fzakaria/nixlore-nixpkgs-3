From: "Illia Shestakov" <illia@ishestakov.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tremc: init at 0.9.1
Date: Wed, 08 Apr 2020 13:04:30 +0000
Message-ID: <84718.patch.af5832c3976f@nixpkgs.nixlore.dev>
In-Reply-To: <84718@nixpkgs.nixlore.dev>
References: <84718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84718/commits/af5832c3976f37d82a1a6ee335c0685f82e818ad
X-GitHub-Login: snglth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../p2p/transmission-remote-cli/default.nix   |  8 ++++--
 .../networking/p2p/tremc/default.nix          | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 35 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/applications/networking/p2p/tremc/default.nix

diff --git a/pkgs/applications/networking/p2p/transmission-remote-cli/default.nix b/pkgs/applications/networking/p2p/transmission-remote-cli/default.nix
index e05ca43eb507..0c6f524b7570 100644
--- a/pkgs/applications/networking/p2p/transmission-remote-cli/default.nix
+++ b/pkgs/applications/networking/p2p/transmission-remote-cli/default.nix
@@ -5,7 +5,8 @@ stdenv.mkDerivation rec {
   version = "1.7.1";
 
   src = fetchurl {
-    url = "https://github.com/fagga/transmission-remote-cli/archive/v${version}.tar.gz";
+    url =
+      "https://github.com/fagga/transmission-remote-cli/archive/v${version}.tar.gz";
     sha256 = "1y0hkpcjf6jw9xig8yf484hbhy63nip0pkchx401yxj81m25l4z9";
   };
 
@@ -17,10 +18,11 @@ stdenv.mkDerivation rec {
     wrapPythonPrograms
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "Curses interface for the Transmission BitTorrent daemon";
-    homepage = https://github.com/fagga/transmission-remote-cli;
+    homepage = "https://github.com/fagga/transmission-remote-cli";
     license = stdenv.lib.licenses.gpl3Plus;
     platforms = stdenv.lib.platforms.unix;
+    maintainers = with maintainers; [ snglth ];
   };
 }
diff --git a/pkgs/applications/networking/p2p/tremc/default.nix b/pkgs/applications/networking/p2p/tremc/default.nix
new file mode 100644
index 000000000000..fa96569c5b96
--- /dev/null
+++ b/pkgs/applications/networking/p2p/tremc/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchurl, python3Packages }:
+
+stdenv.mkDerivation rec {
+  pname = "tremc";
+  version = "0.9.1";
+
+  src = fetchurl {
+    url = "https://github.com/tremc/tremc/archive/${version}.tar.gz";
+    sha256 = "0bs168hn5q6kpz5aiifmkwfwfkhjlnv6l7v29yy05h096bj3f6zc";
+  };
+
+  buildInputs = with python3Packages; [ python wrapPython ];
+
+  buildPhase = "echo skip";
+
+  installPhase = ''
+    install -D tremc $out/bin/tremc
+    install -D tremc.1 $out/share/man/man1/tremc.1
+    wrapPythonPrograms
+  '';
+
+  meta = {
+    description = "Curses interface for the Transmission BitTorrent daemon";
+    homepage = "https://github.com/tremc/tremc";
+    license = stdenv.lib.licenses.gpl3Plus;
+    platforms = stdenv.lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 135318660bbe..26f5a99d7f58 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22146,6 +22146,8 @@ in
 
   tree-from-tags = callPackage ../applications/audio/tree-from-tags { };
 
+  tremc = callPackage ../applications/networking/p2p/tremc {};
+
   tdrop = callPackage ../applications/misc/tdrop { };
 
   tre-command = callPackage ../tools/system/tre-command {};
