From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libast: init at 0.7
Date: Wed, 06 Apr 2016 05:57:29 +0000
Message-ID: <14487.patch.3e9b101522c1@nixpkgs.nixlore.dev>
In-Reply-To: <14487@nixpkgs.nixlore.dev>
References: <14487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14487/commits/3e9b101522c164dd7c5fa4a17a21d6d834b7cf25
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libast/default.nix | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/libraries/libast/default.nix

diff --git a/pkgs/development/libraries/libast/default.nix b/pkgs/development/libraries/libast/default.nix
new file mode 100644
index 000000000000..d392f9a38e1d
--- /dev/null
+++ b/pkgs/development/libraries/libast/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchurl
+, pkgconfig }:
+
+stdenv.mkDerivation rec {
+  name = "libast-${version}";
+  version = "0.7";
+  
+  src = fetchurl {
+    url = "http://www.eterm.org/download/${name}.tar.gz";
+    sha256 = "1w7bs46r4lykfd83kc3bg9i1rxzzlb4ydk23ikf8mx8avz05q1aj";
+  };
+
+  buildInputs = [ pkgconfig ];
+
+  meta = with stdenv.lib; {
+    description = "Library of Assorted Spiffy Things";
+    homepage = "http://www.eterm.org";
+    license = licenses.bsd2;
+    maintainers = [ maintainers.AndersonTorres ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 58cb5d5af746..6d65344de93e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7259,6 +7259,8 @@ in
 
   libass = callPackage ../development/libraries/libass { };
 
+  libast = callPackage ../development/libraries/libast { };
+
   libassuan = callPackage ../development/libraries/libassuan { };
 
   libasyncns = callPackage ../development/libraries/libasyncns { };
