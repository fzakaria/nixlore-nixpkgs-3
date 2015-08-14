From: "Thomas Strobel" <4ZKTUB6TEP74PYJOPWIR013S2AV29YUBW5F9ZH2F4D5UMJUJ6S@hash.domains>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] Add a type "relativePath".
Date: Fri, 14 Aug 2015 12:40:08 +0000
Message-ID: <9250.patch.33af001f3cfb@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250/commits/33af001f3cfba56522c8e8d0ccff99d889745ed9
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index 46ed05d288f2..e155a63276a1 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -224,6 +224,13 @@ rec {
       merge = mergeOneOption;
     };
 
+    relativePath = mkOptionType {
+      name = "relativePath";
+      # Hacky: there is no ‘isRelativePath’ primop.
+      check = x: builtins.substring 0 1 (toString x) != "/";
+      merge = mergeOneOption;
+    };
+
     # drop this in the future:
     list = builtins.trace "`types.list` is deprecated; use `types.listOf` instead" types.listOf;
 
