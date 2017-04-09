From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] types: make shellPackage accept only derivations
Date: Sun, 09 Apr 2017 23:40:02 +0000
Message-ID: <24786.patch.89bf2ba0636b@nixpkgs.nixlore.dev>
In-Reply-To: <24786@nixpkgs.nixlore.dev>
References: <24786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24786/commits/89bf2ba0636b377332b85d060ef53d3ba6509f43
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index c834cc8e6534..c82fa996180d 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -158,8 +158,10 @@ rec {
         in if isDerivation res then res else toDerivation res;
     };
 
-    shellPackage = package // {
-      check = x: (package.check x) && (hasAttr "shellPath" x);
+    shellPackage = mkOptionType {
+      name = "shellPackage";
+      check = x: isDerivation x && hasAttr "shellPath" x;
+      merge = mergeOneOption;
     };
 
     path = mkOptionType {
