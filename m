From: "Aycan iRiCAN" <iricanaycan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Disable tests for haskellngPackages.rematch since it is missing Specs module. rematch is needed by distributed-process-platform.
Date: Sat, 07 Feb 2015 15:44:15 +0000
Message-ID: <6217.patch.03f530a239b1@nixpkgs.nixlore.dev>
In-Reply-To: <6217@nixpkgs.nixlore.dev>
References: <6217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6217/commits/03f530a239b10169f55617dcdece07f7f6118965
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 6e64bde1bb43..866ab3429a88 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -451,6 +451,9 @@ self: super: {
   # Upstream notified by e-mail.
   OpenGLRaw21 = markBrokenVersion "1.2.0.1" super.OpenGLRaw21;
 
+  # module missing: https://github.com/tcrayford/rematch/issues/5
+  rematch = dontCheck super.rematch; 
+
 } // {
 
   # Not on Hackage.
