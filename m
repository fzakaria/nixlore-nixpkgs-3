From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Add tkabber dependency bwidget v1.9.5.
Date: Mon, 04 Jun 2012 19:50:44 +0000
Message-ID: <3.patch.101aa99b7273@nixpkgs.nixlore.dev>
In-Reply-To: <3@nixpkgs.nixlore.dev>
References: <3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3/commits/101aa99b72735cbbf60713d04fada868b1424d4d
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/bwidget/default.nix | 20 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/libraries/bwidget/default.nix

diff --git a/pkgs/development/libraries/bwidget/default.nix b/pkgs/development/libraries/bwidget/default.nix
new file mode 100644
index 000000000000..693e0587a0b2
--- /dev/null
+++ b/pkgs/development/libraries/bwidget/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchurl, tcl }:
+
+stdenv.mkDerivation rec {
+  name = "bwidget-${version}";
+  version = "1.9.5";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/tcllib/bwidget-${version}.tar.gz";
+    sha256 = "1njssjjvfalsfh37prkxwqi4hf0zj1d54qzggvjwpzkm424jjcii";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    ensureDir "$out/tcltk"
+    cp -R *.tcl lang images "$out/tcltk/"
+  '';
+
+  buildInputs = [tcl];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5526d33f1a33..cee6f7a97fe3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3222,6 +3222,8 @@ let
 
   buddy = callPackage ../development/libraries/buddy { };
 
+  bwidget = callPackage ../development/libraries/bwidget { };
+
   caelum = callPackage ../development/libraries/caelum { };
 
   cairomm = callPackage ../development/libraries/cairomm { };
