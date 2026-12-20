From: "Filippo's Agent" <agent@filippo.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yubikey-agent: run internal tests and simplify linker flags
Date: Sun, 20 Dec 2026 22:49:34 +0000
Message-ID: <605248.patch.9f478ed54035@nixpkgs.nixlore.dev>
In-Reply-To: <605248@nixpkgs.nixlore.dev>
References: <605248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605248/commits/9f478ed5403513a913b70f37e2bb52e8a23ba65a
X-GitHub-Login: FiloSottile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Shelley <shelley@exe.dev>
---
 pkgs/by-name/yu/yubikey-agent/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/yu/yubikey-agent/package.nix b/pkgs/by-name/yu/yubikey-agent/package.nix
index 3b945ae5a33e..6cab3d545722 100644
--- a/pkgs/by-name/yu/yubikey-agent/package.nix
+++ b/pkgs/by-name/yu/yubikey-agent/package.nix
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "FiloSottile";
     repo = "yubikey-agent";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-YIIw2pqEoG1jZs9uQfhaXM5Tfj6aXTIrpQ4UrAbY/nY=";
+    hash = "sha256-YIIw2pqEoG1jZs9uQfhaXM5Tfj6aXTIrpQ4UrAbY/nY=";
   };
 
   buildInputs = lib.optional stdenv.hostPlatform.isLinux (lib.getDev pcsclite);
@@ -29,13 +29,7 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-yPzy0r5ogxSE6A433OalqcGVuEvtLm+Vn2fRSXfWdk4=";
 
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
