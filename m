From: "Olivier Bourdoux" <olivier.bourdoux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add package libzxcvbn
Date: Sat, 13 Jan 2018 04:14:41 +0000
Message-ID: <33822.patch.29dee91381d9@nixpkgs.nixlore.dev>
In-Reply-To: <33822@nixpkgs.nixlore.dev>
References: <33822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33822/commits/29dee91381d9211deb524fb83999aca1f8a517da
X-GitHub-Login: xurei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                           |  1 +
 .../libraries/libzxcvbn/default.nix           | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/libraries/libzxcvbn/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index a18e8a24b12c..ff9a699a35f5 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -732,6 +732,7 @@
   wyvie = "Elijah Rum <elijahrum@gmail.com>";
   xaverdh = "Dominik Xaver Hörl <hoe.dom@gmx.de>";
   xnwdd = "Guillermo NWDD <nwdd+nixos@no.team>";
+  xurei = "Olivier Bourdoux <olivier.bourdoux@gmail.com>";
   xvapx = "Marti Serra <marti.serra.coscollano@gmail.com>";
   xwvvvvwx = "David Terry <davidterry@posteo.de>";
   xzfc = "Albert Safin <xzfcpw@gmail.com>";
diff --git a/pkgs/development/libraries/libzxcvbn/default.nix b/pkgs/development/libraries/libzxcvbn/default.nix
new file mode 100644
index 000000000000..7f17c504849a
--- /dev/null
+++ b/pkgs/development/libraries/libzxcvbn/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchgit }:
+stdenv.mkDerivation rec {
+  name = "libzxcvbn0_${version}";
+  version = "2.3";
+
+  src = fetchgit {
+    url = "https://github.com/tsyrogit/zxcvbn-c";
+    rev = "50b74db43bc3467b3fbf28b10606e955b40566ed";
+    sha256 = "1m097b4qq1r3kk4b236pc3mpaj22il9fh43ifagad5wy54x8zf7b";
+  };
+
+  installPhase = ''
+    mkdir -p $out/lib
+    cp -R libzxcvbn.so* $out/lib/
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/tsyrogit/zxcvbn-c;
+    description = "A C/C++ implementation of the zxcvbn password strength estimation";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ xurei ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 71668f56bc46..369ec8774af2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10047,6 +10047,8 @@ with pkgs;
 
   libzdb = callPackage ../development/libraries/libzdb { };
 
+  libzxcvbn = callPackage ../development/libraries/libzxcvbn { };
+
   libwacom = callPackage ../development/libraries/libwacom { };
 
   lightning = callPackage ../development/libraries/lightning { };
