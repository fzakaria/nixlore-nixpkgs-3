From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] Security: Remove pkgs aliases of gdbGuile.
Date: Sat, 02 Apr 2016 16:44:54 +0000
Message-ID: <14398.patch.c83196e88a47@nixpkgs.nixlore.dev>
In-Reply-To: <14398@nixpkgs.nixlore.dev>
References: <14398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14398/commits/c83196e88a4781a867d4bd010c553d67b419d192
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index da1f82d5f0a1..23e7d6c4ff50 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6273,7 +6273,7 @@ in
     inherit (gnu) mig;
   };
 
-  gdbGuile = lowPrio (gdb.override { inherit guile; });
+  gdbGuile = lowPrio (self.gdb.override { inherit guile; });
 
   gdbCross = lowPrio (callPackage ../development/tools/misc/gdb {
     target = crossSystem;
