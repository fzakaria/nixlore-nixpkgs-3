From: "Kim Burgess" <kim@acaprojects.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teleport: init at 2.4.0
Date: Wed, 31 Jan 2018 13:25:26 +0000
Message-ID: <34456.patch.6c5346bd7cd0@nixpkgs.nixlore.dev>
In-Reply-To: <34456@nixpkgs.nixlore.dev>
References: <34456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34456/commits/6c5346bd7cd03c5a4ce252bb8e588cfe2140833e
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                  |  1 +
 pkgs/tools/misc/teleport/default.nix | 34 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 3 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/misc/teleport/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 36ff2d154d85..dd27c8702cab 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -354,6 +354,7 @@
   KibaFox = "Kiba Fox <kiba.fox@foxypossibilities.com>";
   kierdavis = "Kier Davis <kierdavis@gmail.com>";
   kiloreux = "Kiloreux Emperex <kiloreux@gmail.com>";
+  kimburgess = "Kim Burgess <kim@acaprojects.com>";
   kini = "Keshav Kini <keshav.kini@gmail.com>";
   kkallio = "Karn Kallio <tierpluspluslists@gmail.com>";
   knedlsepp = "Josef Kemetmüller <josef.kemetmueller@gmail.com>";
diff --git a/pkgs/tools/misc/teleport/default.nix b/pkgs/tools/misc/teleport/default.nix
new file mode 100644
index 000000000000..d7815c3df828
--- /dev/null
+++ b/pkgs/tools/misc/teleport/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchurl }:
+stdenv.mkDerivation rec {
+  name = "teleport-v${version}";
+  version = "2.4.0";
+
+  src = fetchurl {
+    url = "https://github.com/gravitational/teleport/releases/download/v${version}/${name}-linux-amd64-bin.tar.gz";
+    sha256 = "ab00de7d7f09a0768ebf40fe075ebfaa81891ae0238abc30bc5662fe25d881e9";
+  };
+  sourceRoot = ".";
+  unpackCmd = ''
+    tar -zxf $src teleport/{tctl,teleport,tsh}
+  '';
+
+  buildPhase = ":";   # nothing to build
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -R teleport/* $out/bin
+  '';
+  preFixup = ''
+    patchelf \
+      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      $out/bin/*
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://gravitational.com/teleport/;
+    description = "Modern SSH server for clusters and teams";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.kimburgess ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d89ab305966f..c97e858735dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4834,6 +4834,8 @@ with pkgs;
 
   telegraf = callPackage ../servers/monitoring/telegraf { };
 
+  teleport = callPackage ../tools/misc/teleport { };
+
   telepresence = callPackage ../tools/networking/telepresence { };
 
   tewisay = callPackage ../tools/misc/tewisay { };
