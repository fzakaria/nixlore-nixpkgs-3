From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] nixVersions: garbage collect old removed aliases
Date: Wed, 30 Dec 2026 17:16:43 +0000
Message-ID: <609506.patch.2d6f141b8d60@nixpkgs.nixlore.dev>
In-Reply-To: <609506@nixpkgs.nixlore.dev>
References: <609506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609506/commits/2d6f141b8d60439ee346b0021bdd2b4eaeb1dc23
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything below 2.34 has been deleted before 26.11 branchoff already,
so it seems like a good time to do this.
---
 pkgs/tools/package-management/nix/default.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 2ae5df87f910..117cb374ac2e 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -242,23 +242,7 @@ lib.makeExtensible (
         ) (lib.range 4 23)
       )
       // {
-        nixComponents_2_27 = throw "nixComponents_2_27 has been removed. use nixComponents_2_35.";
-        nixComponents_2_29 = throw "nixComponents_2_29 has been removed. use nixComponents_2_35.";
-        nixComponents_2_30 = throw "nixComponents_2_30 has been removed. use nixComponents_2_35.";
-        nixComponents_2_31 = throw "nixComponents_2_31 has been removed. use nixComponents_2_35.";
-        nixComponents_2_32 = throw "nixComponents_2_32 has been removed. use nixComponents_2_35.";
-        nixComponents_2_33 = throw "nixComponents_2_33 has been removed. use nixComponents_2_35.";
         nixComponents_2_34 = throw "nixComponents_2_34 has been removed. use nixComponents_2_35.";
-        nix_2_24 = throw "nix_2_24 has been removed. use nix_2_35.";
-        nix_2_26 = throw "nix_2_26 has been removed. use nix_2_35.";
-        nix_2_27 = throw "nix_2_27 has been removed. use nix_2_35.";
-        nix_2_25 = throw "nix_2_25 has been removed. use nix_2_35.";
-        nix_2_28 = throw "nix_2_28 has been removed. use nix_2_35.";
-        nix_2_29 = throw "nix_2_29 has been removed. use nix_2_35.";
-        nix_2_30 = throw "nix_2_30 has been removed. use nix_2_35.";
-        nix_2_31 = throw "nix_2_31 has been removed. use nix_2_35.";
-        nix_2_32 = throw "nix_2_32 has been removed. use nix_2_35.";
-        nix_2_33 = throw "nix_2_33 has been removed. use nix_2_35.";
         nix_2_34 = throw "nix_2_34 has been removed. use nix_2_35.";
 
         minimum = throw "nixVersions.minimum has been removed. Use a specific version instead.";
