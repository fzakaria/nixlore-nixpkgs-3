From: "Filippo's Agent" <agent@filippo.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yubikey-agent: 0.1.6 -> 0.2.0
Date: Sun, 20 Dec 2026 22:49:33 +0000
Message-ID: <605248.patch.02435ac1b02b@nixpkgs.nixlore.dev>
In-Reply-To: <605248@nixpkgs.nixlore.dev>
References: <605248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605248/commits/02435ac1b02bc84366dcc12bed7ce0b55125a7f1
X-GitHub-Login: FiloSottile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220224933.9vKOkYOow4zPr7EMPMawCJwAZ6Yq9bJbvvLaSI2Vq00@z>

Co-authored-by: Filippo Valsorda <hi@filippo.io>
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/yu/yubikey-agent/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/yu/yubikey-agent/package.nix b/pkgs/by-name/yu/yubikey-agent/package.nix
index 770d8186ce23..3b945ae5a33e 100644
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
+    sha256 = "sha256-YIIw2pqEoG1jZs9uQfhaXM5Tfj6aXTIrpQ4UrAbY/nY=";
   };
 
   buildInputs = lib.optional stdenv.hostPlatform.isLinux (lib.getDev pcsclite);
@@ -24,12 +24,10 @@ buildGoModule (finalAttrs: {
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
 
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
-    substituteInPlace main.go --replace 'notify-send' ${libnotify}/bin/notify-send
+    substituteInPlace main.go --replace-fail 'notify-send' ${libnotify}/bin/notify-send
   '';
 
-  vendorHash = "sha256-+IRPs3wm3EvIgfQRpzcVpo2JBaFQlyY/RI1G7XfVS84=";
-
-  doCheck = false;
+  vendorHash = "sha256-yPzy0r5ogxSE6A433OalqcGVuEvtLm+Vn2fRSXfWdk4=";
 
   subPackages = [ "." ];
 
@@ -42,7 +40,7 @@ buildGoModule (finalAttrs: {
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     mkdir -p $out/lib/systemd/user
     substitute contrib/systemd/user/yubikey-agent.service $out/lib/systemd/user/yubikey-agent.service \
-      --replace 'ExecStart=yubikey-agent' "ExecStart=$out/bin/yubikey-agent"
+      --replace-fail 'ExecStart=yubikey-agent' "ExecStart=$out/bin/yubikey-agent"
   '';
 
   meta = {
