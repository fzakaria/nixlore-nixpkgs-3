From: "Filippo's Agent" <agent@filippo.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yubikey-agent: run internal tests and simplify linker flags
Date: Mon, 21 Dec 2026 12:58:42 +0000
Message-ID: <605515.patch.b75929d6cb54@nixpkgs.nixlore.dev>
In-Reply-To: <605515@nixpkgs.nixlore.dev>
References: <605515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605515/commits/b75929d6cb54fe6429e9c8ff96e97b5251e8275f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2c02823e38e3d2c45893347019ba8ac1a4c09eb9)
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
