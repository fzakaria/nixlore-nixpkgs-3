From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] bash_5: change attribute name to fit conventions
Date: Tue, 08 Jan 2019 06:00:41 +0000
Message-ID: <53628.patch.d74d2e8ed3ca@nixpkgs.nixlore.dev>
In-Reply-To: <53628@nixpkgs.nixlore.dev>
References: <53628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53628/commits/d74d2e8ed3ca6f5321a39d88ba508bbe5d4e4ab0
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for different versions we use underscore
---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4c0736572db3..6a0c90b23280 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6499,8 +6499,8 @@ in
   any-nix-shell = callPackage ../shells/any-nix-shell { };
 
   bash = lowPrio (callPackage ../shells/bash/4.4.nix { });
-  bash5 = lowPrio (callPackage ../shells/bash/5.0.nix { });
-  bash5Interactive = lowPrio (callPackage ../shells/bash/5.0.nix {
+  bash_5 = lowPrio (callPackage ../shells/bash/5.0.nix { });
+  bashInteractive_5 = lowPrio (callPackage ../shells/bash/5.0.nix {
     interactive = true;
     withDocs = true;
   });
