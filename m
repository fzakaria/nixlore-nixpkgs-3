From: "Sean Bartell" <yotann@yotann.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: disable PaX mprotect() hardening
Date: Fri, 28 Oct 2016 16:28:37 +0000
Message-ID: <19951.patch.eec90f2c99dd@nixpkgs.nixlore.dev>
In-Reply-To: <19951@nixpkgs.nixlore.dev>
References: <19951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19951/commits/eec90f2c99ddebe21a76ad25008d5e88654d9e56
X-GitHub-Login: yotann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 7c92df30311f..bdaf74e7a5b3 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -42,6 +42,7 @@ in stdenv.mkDerivation {
   '';
 
   postInstall = ''
+    paxmark m $out/bin/node
     PATH=$out/bin:$PATH patchShebangs $out
   '';
 
