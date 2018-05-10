From: "Satoshi Shishiku" <satoshi.shishiku@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hideSubTree: add to break recursion
Date: Thu, 10 May 2018 20:38:27 +0000
Message-ID: <40303.patch.16cffe7456e4@nixpkgs.nixlore.dev>
In-Reply-To: <40303@nixpkgs.nixlore.dev>
References: <40303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40303/commits/16cffe7456e41a8060e2a4d2d6c41e4a10e07b90
X-GitHub-Login: sshisk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This function is helpful for infinitely recursive types to stop traversing early.
Without this infinitely recursive options crash Nix during documentation build.
---
 lib/types.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index 244cbb6b5354..5c305bd5d502 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -680,6 +680,12 @@ rec {
     # Augment the given type with an additional type check function.
     addCheck = elemType: check: elemType // { check = x: elemType.check x && check x; };
 
+    # Break documentation recursion in infinitely nested submodules.
+    hideSubTree = elemType: elemType // {
+      getSubOptions = prefix: {};
+      getSubModules = null;
+    };
+
   };
 };
 
