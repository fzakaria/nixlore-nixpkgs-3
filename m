From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bettercap: 2.42.0 -> 2.43.0
Date: Wed, 23 Dec 2026 10:32:59 +0000
Message-ID: <606345.patch.85202a603357@nixpkgs.nixlore.dev>
In-Reply-To: <606345@nixpkgs.nixlore.dev>
References: <606345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606345/commits/85202a60335772d2596ca32d68464ead0baf3a34
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/bettercap/bettercap/releases/tag/v2.43.0
Diff: https://github.com/bettercap/bettercap/compare/v2.42.0...v2.43.0

wrapProgram to add iptables and iw run-time dependencies on linux
devices
---
 pkgs/by-name/be/bettercap/package.nix | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/be/bettercap/package.nix b/pkgs/by-name/be/bettercap/package.nix
index 868c0a0d4cd0..543e644d8fe6 100644
--- a/pkgs/by-name/be/bettercap/package.nix
+++ b/pkgs/by-name/be/bettercap/package.nix
@@ -3,7 +3,10 @@
   stdenv,
   buildGoModule,
   fetchFromGitHub,
+  makeWrapper,
   pkg-config,
+  iptables,
+  iw,
   libpcap,
   libnfnetlink,
   libnetfilter_queue,
@@ -12,18 +15,21 @@
 
 buildGoModule (finalAttrs: {
   pname = "bettercap";
-  version = "2.42.0";
+  version = "2.43.0";
 
   src = fetchFromGitHub {
     owner = "bettercap";
     repo = "bettercap";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-oNPa+QThiQ5vJwUa9pCQUYS/uYAwRzEmIgtfOTWToPs=";
+    sha256 = "sha256-MXqenfyPHYdPMVoIECoHtSB3sSImfMNYoAI0e+qn7DU=";
   };
 
-  vendorHash = "sha256-LVl105ItFXVLXdGLGtO3LaYl9mrMbIHd515Huv7gGHs=";
+  vendorHash = "sha256-fQsg075SFS7ybYkRIvKq1SBFW90d/7io+avddNiMfkE=";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+  ];
   buildInputs = [
     libpcap
     libusb1
@@ -33,6 +39,17 @@ buildGoModule (finalAttrs: {
     libnetfilter_queue
   ];
 
+  # Wrap run-time dependencies
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    wrapProgram $out/bin/bettercap \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          iptables
+          iw
+        ]
+      }
+  '';
+
   __darwinAllowLocalNetworking = true;
 
   meta = {
