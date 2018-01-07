From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raiblocks: init at 9.0
Date: Sun, 07 Jan 2018 15:58:29 +0000
Message-ID: <33574.patch.5e7d4b226872@nixpkgs.nixlore.dev>
In-Reply-To: <33574@nixpkgs.nixlore.dev>
References: <33574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33574/commits/5e7d4b2268724b969677127ede6ee5e265e12976
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../altcoins/raiblocks/default.nix            | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/altcoins/raiblocks/default.nix

diff --git a/pkgs/applications/altcoins/raiblocks/default.nix b/pkgs/applications/altcoins/raiblocks/default.nix
new file mode 100644
index 000000000000..5c4f4dbaf2f2
--- /dev/null
+++ b/pkgs/applications/altcoins/raiblocks/default.nix
@@ -0,0 +1,28 @@
+{lib, pkgs, stdenv, fetchFromGitHub, cmake, pkgconfig, boost, python, ...}:
+
+stdenv.mkDerivation rec {
+
+  name = "${pname}-${version}";
+  pname = "raiblocks";
+  version = "9.0";
+
+  src = fetchFromGitHub {
+    owner = "clemahieu";
+    repo = pname;
+    rev = "V${version}";
+    sha256 = "1b41hn9hb60m4lwpqrqlk3idc29cdhgx6i8ww3lki1mh78cfpypa";
+    fetchSubmodules = true;
+  };
+
+  RAIBLOCKS_GUI = "ON";
+
+  BOOST_ROOT = "${boost}";
+
+  nativeBuildInputs = [ cmake pkgconfig ];
+  buildInputs = [ boost python ];
+
+  buildPhase = ''
+    make rai_wallet
+  '';
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c9bbbbf396c5..fbe838965182 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4526,6 +4526,8 @@ with pkgs;
 
   radvd = callPackage ../tools/networking/radvd { };
 
+  raiblocks = callPackage ../applications/altcoins/raiblocks { };
+
   rainbowstream = pythonPackages.rainbowstream;
 
   rambox = callPackage ../applications/networking/instant-messengers/rambox { };
