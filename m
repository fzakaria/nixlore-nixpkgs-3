From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] types: add stringPath
Date: Sun, 09 Apr 2017 23:40:03 +0000
Message-ID: <24786.patch.bd268ea0513c@nixpkgs.nixlore.dev>
In-Reply-To: <24786@nixpkgs.nixlore.dev>
References: <24786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24786/commits/bd268ea0513c7493212505269e6120296f9c05d0
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index c82fa996180d..858499c297ce 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -171,6 +171,12 @@ rec {
       merge = mergeOneOption;
     };
 
+    stringPath = mkOptionType {
+      name = "stringPath";
+      check = x: str.check x && path.check x;
+      merge = mergeOneOption;
+    };
+
     # drop this in the future:
     list = builtins.trace "`types.list' is deprecated; use `types.listOf' instead" types.listOf;
 
