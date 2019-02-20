From: "Vincent Weisner" <vincentweisner@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update default.nix
Date: Wed, 20 Feb 2019 12:32:41 +0000
Message-ID: <56090.patch.f4e884a00345@nixpkgs.nixlore.dev>
In-Reply-To: <56090@nixpkgs.nixlore.dev>
References: <56090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56090/commits/f4e884a0034526886b6d6c24b2e902bb37e8c759
X-GitHub-Login: vincrusher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/bintools-wrapper/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 4122af898de9..29f8967a4a4e 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -187,6 +187,7 @@ stdenv.mkDerivation {
       else if targetPlatform.isPower then if targetPlatform.isBigEndian then "ppc" else "lppc"
       else if targetPlatform.isSparc then "sparc"
       else if targetPlatform.isAvr then "avr"
+      else if targetPlatform.isAlpha the "alpha"
       else throw "unknown emulation for platform: " + targetPlatform.config;
     in targetPlatform.platform.bfdEmulation or (fmt + sep + arch);
 
