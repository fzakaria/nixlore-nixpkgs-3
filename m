From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] Security Static Analysis: forceNativeDrv and lowPrio are not changing the evaluation depth of the derivations.
Date: Fri, 06 Nov 2015 22:10:56 +0000
Message-ID: <10851.patch.847405c6abae@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851/commits/847405c6abaee65718877647de36dd93b2de510c
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/security/static-analaysis.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/test/security/static-analaysis.nix b/pkgs/test/security/static-analaysis.nix
index 14a7d3958466..03d2e90b6511 100644
--- a/pkgs/test/security/static-analaysis.nix
+++ b/pkgs/test/security/static-analaysis.nix
@@ -43,7 +43,9 @@ let
       # returned by it.
       validFunctionName = path:
         let funName = elemAt path (length path - 1); in
-          ! elem funName [ "newScope" "callPackage" "callPackages" "callPackage_i686" "mkDerivation" ];
+          ! elem funName [ "newScope" "callPackage" "callPackages" "callPackage_i686" "mkDerivation"
+            "forceNativeDrv" "lowPrio"
+          ];
 
       annotateValue = path: value:
         if isDerivation value then
