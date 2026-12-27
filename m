From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] romm: pin frontend to nodejs_24 to fix build
Date: Sun, 27 Dec 2026 07:22:14 +0000
Message-ID: <607943.patch.d8b22a8d9904@nixpkgs.nixlore.dev>
In-Reply-To: <607943@nixpkgs.nixlore.dev>
References: <607943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607943/commits/d8b22a8d990452f9a0244f8c52292013d260fa38
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/romm/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ro/romm/package.nix b/pkgs/by-name/ro/romm/package.nix
index f44271623211..6f299ea6bacf 100644
--- a/pkgs/by-name/ro/romm/package.nix
+++ b/pkgs/by-name/ro/romm/package.nix
@@ -9,6 +9,7 @@
   p7zip,
   python3,
   runtimeShell,
+  nodejs_24,
 }:
 
 stdenvNoCC.mkDerivation (
@@ -175,6 +176,8 @@ stdenvNoCC.mkDerivation (
         npmFlags = [ "--ignore-scripts" ];
         makeCacheWritable = true;
 
+        nodejs = nodejs_24;
+
         installPhase = ''
           runHook preInstall
           cp -r dist $out
