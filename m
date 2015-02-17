From: "Aycan iRiCAN" <iricanaycan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] disable tests for haskellngPackages.http-streams since it doesn't include test modules
Date: Tue, 17 Feb 2015 13:23:56 +0000
Message-ID: <6398.patch.c723352d7741@nixpkgs.nixlore.dev>
In-Reply-To: <6398@nixpkgs.nixlore.dev>
References: <6398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6398/commits/c723352d7741f5b348be652b35e8c2f1a1908c22
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d30e3061d8d0..df7846b8e07c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -462,6 +462,9 @@ self: super: {
     doHaddock = false;
   });
 
+  # https://github.com/afcowie/http-streams/issues/80
+  http-streams = dontCheck super.http-streams;
+
 } // {
 
   # Not on Hackage.
