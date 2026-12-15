From: =?utf-8?q?Friedrich_Sch=C3=B6ller?= <friedrich.schoeller@spacelike.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] hans: 1.1 -> 2.0.0
Date: Tue, 15 Dec 2026 18:48:26 +0000
Message-ID: <602901.patch.32a04621c094@nixpkgs.nixlore.dev>
In-Reply-To: <602901@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901/commits/32a04621c094935598c6ead8de2e7eed5ddc8750
X-GitHub-Login: friedrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215184826.6JI93TmJm5KdQQF4oQgKQRh6h9aFgxEGP0ZXx8BdSKM@z>

https://github.com/friedrich/hans/blob/v2.0.0/CHANGES

Assisted-by: pi 1.10.0 (claude-opus-5-5)
---
 nixos/modules/services/networking/hans.nix | 45 ++++++++++++---------
 pkgs/by-name/ha/hans/package.nix           | 47 +++++++++++-----------
 2 files changed, 49 insertions(+), 43 deletions(-)

diff --git a/nixos/modules/services/networking/hans.nix b/nixos/modules/services/networking/hans.nix
index a0445790ee38..c3690983e2fe 100644
--- a/nixos/modules/services/networking/hans.nix
+++ b/nixos/modules/services/networking/hans.nix
@@ -1,4 +1,3 @@
-# NixOS module for hans, ip over icmp daemon
 {
   config,
   lib,
@@ -7,16 +6,10 @@
 }:
 let
   cfg = config.services.hans;
-
   hansUser = "hans";
-
 in
 {
-
-  ### configuration
-
   options = {
-
     services.hans = {
       clients = lib.mkOption {
         default = { };
@@ -55,10 +48,8 @@ in
 
               passwordFile = lib.mkOption {
                 type = lib.types.str;
-                default = "";
                 description = "File that contains password";
               };
-
             };
           }
         );
@@ -93,16 +84,12 @@ in
 
         passwordFile = lib.mkOption {
           type = lib.types.str;
-          default = "";
           description = "File that contains password";
         };
       };
-
     };
   };
 
-  ### implementation
-
   config = lib.mkIf (cfg.server.enable || cfg.clients != { }) {
     boot.kernel.sysctl = lib.optionalAttrs cfg.server.respondToSystemPings {
       "net.ipv4.icmp_echo_ignore_all" = 1;
@@ -116,9 +103,16 @@ in
           description = "hans client - ${name}";
           after = [ "network.target" ];
           wantedBy = [ "multi-user.target" ];
-          script = "${pkgs.hans}/bin/hans -f -u ${hansUser} ${cfg.extraConfig} -c ${cfg.server} ${
-            lib.optionalString (cfg.passwordFile != "") "-p $(cat \"${cfg.passwordFile}\")"
-          }";
+          script = toString [
+            "${pkgs.hans}/bin/hans"
+            "-u"
+            hansUser
+            cfg.extraConfig
+            "-c"
+            cfg.server
+            "--passphrase-file"
+            (lib.escapeShellArg cfg.passwordFile)
+          ];
           serviceConfig = {
             RestartSec = "30s";
             Restart = "always";
@@ -135,9 +129,17 @@ in
           description = "hans, ip over icmp server daemon";
           after = [ "network.target" ];
           wantedBy = [ "multi-user.target" ];
-          script = "${pkgs.hans}/bin/hans -f -u ${hansUser} ${cfg.server.extraConfig} -s ${cfg.server.ip} ${lib.optionalString cfg.server.respondToSystemPings "-r"} ${
-            lib.optionalString (cfg.server.passwordFile != "") "-p $(cat \"${cfg.server.passwordFile}\")"
-          }";
+          script = toString [
+            "${pkgs.hans}/bin/hans"
+            "-u"
+            hansUser
+            cfg.server.extraConfig
+            "-s"
+            cfg.server.ip
+            (lib.optionalString cfg.server.respondToSystemPings "-r")
+            "--passphrase-file"
+            (lib.escapeShellArg cfg.server.passwordFile)
+          ];
         };
       };
 
@@ -147,5 +149,8 @@ in
     };
   };
 
-  meta.maintainers = [ ];
+  meta.maintainers = with lib.maintainers; [
+    friedrich
+    paumr
+  ];
 }
diff --git a/pkgs/by-name/ha/hans/package.nix b/pkgs/by-name/ha/hans/package.nix
index b39eb61879d2..60377ff53a48 100644
--- a/pkgs/by-name/ha/hans/package.nix
+++ b/pkgs/by-name/ha/hans/package.nix
@@ -1,44 +1,45 @@
 {
   lib,
-  stdenv,
+  rustPlatform,
   fetchFromGitHub,
-  net-tools,
+  versionCheckHook,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hans";
-  version = "1.1";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
-    sha256 = "sha256-r6IDs8Seys94LBNnedcfVX5aW8x//ZN0Yh/DGTg8niA=";
-    rev = "v${finalAttrs.version}";
-    repo = "hans";
     owner = "friedrich";
+    repo = "hans";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-r1yL0rTHxdlhP0EF2gL0W6j5E0ESjafQfC9CZg4HVOo=";
   };
 
-  buildInputs = [ net-tools ];
-
-  postPatch = ''
-    substituteInPlace src/tun.cpp --replace "/sbin/" "${net-tools}/bin/"
-  '';
+  cargoHash = "sha256-HnUK6Fz4W7EjHzNpInhgV1SPosJMpNjF7XBWHPw6/Xk=";
 
-  enableParallelBuilding = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
-  installPhase = ''
-    install -D -m0755 hans $out/bin/hans
-  '';
+  passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Tunnel IPv4 over ICMP";
+    description = "IP over ICMP tunnel";
     longDescription = ''
-      Hans makes it possible to tunnel IPv4 through ICMP echo packets, so you
-      could call it a ping tunnel. This can be useful when you find yourself in
-      the situation that your Internet access is firewalled, but pings are
-      allowed.
+      Hans is a ping tunnel that carries IPv4 traffic over ICMP echo packets.
+      This can be useful when Internet access is restricted by a firewall but
+      pings are allowed.
     '';
     homepage = "https://code.gerade.org/hans/";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
+    changelog = "https://github.com/friedrich/hans/blob/v${finalAttrs.version}/CHANGES";
+    license = lib.licenses.mit;
+    platforms =
+      lib.platforms.linux ++ lib.platforms.darwin ++ lib.platforms.freebsd ++ lib.platforms.openbsd;
     mainProgram = "hans";
+    maintainers = with lib.maintainers; [
+      friedrich
+      paumr
+    ];
   };
 })
