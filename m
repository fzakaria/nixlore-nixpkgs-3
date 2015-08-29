From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] prometheus: Include console templates and libraries
Date: Sat, 29 Aug 2015 21:51:54 +0000
Message-ID: <9539.patch.96882b14d5e4@nixpkgs.nixlore.dev>
In-Reply-To: <9539@nixpkgs.nixlore.dev>
References: <9539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9539/commits/96882b14d5e400dbca8c0b3c1735e4e7579f1606
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also tweaked to work with the recent goPackages multiple-outputs stuff.
---
 pkgs/servers/monitoring/prometheus/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
index c6ed75e0d099..bdf87e279ba3 100644
--- a/pkgs/servers/monitoring/prometheus/default.nix
+++ b/pkgs/servers/monitoring/prometheus/default.nix
@@ -1,6 +1,6 @@
 { stdenv, lib, goPackages, fetchFromGitHub, vim }:
 
-goPackages.buildGoPackage rec {
+let self = goPackages.buildGoPackage rec {
   name = "prometheus-${version}";
   version = "0.15.1";
   goPackagePath = "github.com/prometheus/prometheus";
@@ -27,6 +27,12 @@ goPackages.buildGoPackage rec {
     yaml-v2
   ];
 
+  preInstall = ''
+    mkdir -p "$bin/share/doc/prometheus" "$bin/etc/prometheus"
+    cp -a $src/documentation/* $bin/share/doc/prometheus
+    cp -a $src/console_libraries $src/consoles $bin/etc/prometheus
+  '';
+
   # Metadata that gets embedded into the binary
   buildFlagsArray = let t = "${goPackagePath}/version"; in
   ''
@@ -46,4 +52,6 @@ goPackages.buildGoPackage rec {
     maintainers = with maintainers; [ benley ];
     platforms = platforms.unix;
   };
-}
+};
+
+in self.bin
