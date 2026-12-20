From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yubikey-agent: 0.1.6 -> 0.2.0
Date: Sun, 20 Dec 2026 22:38:52 +0000
Message-ID: <605245.patch.33da8b1acd23@nixpkgs.nixlore.dev>
In-Reply-To: <605245@nixpkgs.nixlore.dev>
References: <605245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605245/commits/33da8b1acd233b810c11a01c6bdd0f41ea04b3a3
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/FiloSottile/yubikey-agent/releases/tag/v0.2.0
https://github.com/FiloSottile/yubikey-agent/compare/v0.1.6...v0.2.0
---
 pkgs/by-name/yu/yubikey-agent/package.nix | 21 +++++++--------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/yu/yubikey-agent/package.nix b/pkgs/by-name/yu/yubikey-agent/package.nix
index 770d8186ce23..d5353612247a 100644
--- a/pkgs/by-name/yu/yubikey-agent/package.nix
+++ b/pkgs/by-name/yu/yubikey-agent/package.nix
@@ -11,12 +11,12 @@
 buildGoModule (finalAttrs: {
   pname = "yubikey-agent";
 
-  version = "0.1.6";
+  version = "0.2.0";
   src = fetchFromGitHub {
     owner = "FiloSottile";
     repo = "yubikey-agent";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Knk1ipBOzjmjrS2OFUMuxi1TkyDcSYlVKezDWT//ERY=";
+    hash = "sha256-YIIw2pqEoG1jZs9uQfhaXM5Tfj6aXTIrpQ4UrAbY/nY=";
   };
 
   buildInputs = lib.optional stdenv.hostPlatform.isLinux (lib.getDev pcsclite);
@@ -24,25 +24,17 @@ buildGoModule (finalAttrs: {
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
 
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
-    substituteInPlace main.go --replace 'notify-send' ${libnotify}/bin/notify-send
+    substituteInPlace main.go --replace-fail 'notify-send' ${libnotify}/bin/notify-send
   '';
 
-  vendorHash = "sha256-+IRPs3wm3EvIgfQRpzcVpo2JBaFQlyY/RI1G7XfVS84=";
+  vendorHash = "sha256-yPzy0r5ogxSE6A433OalqcGVuEvtLm+Vn2fRSXfWdk4=";
 
-  doCheck = false;
-
-  subPackages = [ "." ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.Version=${finalAttrs.version}"
-  ];
+  ldflags = [ "-s" ];
 
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     mkdir -p $out/lib/systemd/user
     substitute contrib/systemd/user/yubikey-agent.service $out/lib/systemd/user/yubikey-agent.service \
-      --replace 'ExecStart=yubikey-agent' "ExecStart=$out/bin/yubikey-agent"
+      --replace-fail 'ExecStart=yubikey-agent' "ExecStart=$out/bin/yubikey-agent"
   '';
 
   meta = {
@@ -51,6 +43,7 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.bsd3;
     homepage = "https://filippo.io/yubikey-agent";
     maintainers = with lib.maintainers; [
+      azahi
       philandstuff
       rawkode
     ];
