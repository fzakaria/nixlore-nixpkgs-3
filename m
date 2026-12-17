From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.crypton-x509-system: drop the darwin /usr/bin/security patch
Date: Thu, 17 Dec 2026 22:49:17 +0000
Message-ID: <603983.patch.468e96ec102c@nixpkgs.nixlore.dev>
In-Reply-To: <603983@nixpkgs.nixlore.dev>
References: <603983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603983/commits/468e96ec102cd2a9828d16c40a347f0a633aac91
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../development/haskell-modules/configuration-darwin.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 44a0baff0e67..86d69305f0ee 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -83,15 +83,6 @@ self: super:
         + (drv.postPatch or "");
       }
     ) super.x509-system;
-    crypton-x509-system = overrideCabal (
-      drv:
-      lib.optionalAttrs (!pkgs.stdenv.cc.nativeLibc) {
-        postPatch = ''
-          substituteInPlace System/X509/MacOS.hs --replace-fail security /usr/bin/security
-        ''
-        + (drv.postPatch or "");
-      }
-    ) super.crypton-x509-system;
     HsOpenSSL-x509-system = overrideCabal (
       drv:
       lib.optionalAttrs (!pkgs.stdenv.cc.nativeLibc) {
