From: "Pascal Wittmann" <mail@pascal-wittmann.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add bgs, a simple background setter for X
Date: Tue, 01 Oct 2013 15:13:31 +0000
Message-ID: <1032.patch.fec7a8228dcb@nixpkgs.nixlore.dev>
In-Reply-To: <1032@nixpkgs.nixlore.dev>
References: <1032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1032/commits/fec7a8228dcb4bdc02a688a0ac297af9a023d77b
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/lib/maintainers.nix        |  1 +
 pkgs/tools/X11/bgs/default.nix  | 26 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 3 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/X11/bgs/default.nix

diff --git a/pkgs/lib/maintainers.nix b/pkgs/lib/maintainers.nix
index 9b1699de0ccd..06c71b2b7ac8 100644
--- a/pkgs/lib/maintainers.nix
+++ b/pkgs/lib/maintainers.nix
@@ -43,6 +43,7 @@
   phreedom = "Evgeny Egorochkin <phreedom@yandex.ru>";
   pierron = "Nicolas B. Pierron <nixos@nbp.name>";
   piotr = "Piotr Pietraszkiewicz <ppietrasa@gmail.com>";
+  pSub = "Pascal Wittmann <mail@pascal-wittmann.de>";
   qknight = "Joachim Schiele <js@lastlog.de>";
   raskin = "Michael Raskin <7c6f434c@mail.ru>";
   rickynils = "Rickard Nilsson <rickynils@gmail.com>";
diff --git a/pkgs/tools/X11/bgs/default.nix b/pkgs/tools/X11/bgs/default.nix
new file mode 100644
index 000000000000..8b673f559158
--- /dev/null
+++ b/pkgs/tools/X11/bgs/default.nix
@@ -0,0 +1,26 @@
+{stdenv, fetchurl, libX11, libXinerama, imlib2}:
+
+with stdenv.lib;
+
+stdenv.mkDerivation rec {
+
+  name = "bgs-${version}";
+  version = "0.5";
+
+  src = fetchurl {
+    url = "https://github.com/Gottox/bgs/archive/${version}.tar.gz";
+    sha256 = "67fe16e3483f30f940005856fbb3246e1f99cf58371470e0d6668a27acbaefb9";
+  };
+
+  buildInputs = [ libX11 libXinerama imlib2 ];
+
+  preConfigure = [ ''sed -i "s@PREFIX = /usr/local@PREFIX = $out@g" config.mk'' ];
+
+  meta = { 
+      description = "bgs is an extremely fast and small background setter for X.";
+      license = "MIT";
+      platforms = with stdenv.lib.platforms; all;
+      maintainers = with stdenv.lib.maintainers; [pSub]; 
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d28109e7a271..108fb74158ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -574,6 +574,8 @@ let
 
   bacula = callPackage ../tools/backup/bacula { };
 
+  bgs = callPackage ../tools/X11/bgs { };
+  
   bibtextools = callPackage ../tools/typesetting/bibtex-tools {
     inherit (strategoPackages016) strategoxt sdf;
   };
