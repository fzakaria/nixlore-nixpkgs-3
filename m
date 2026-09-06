From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/tests/ceph: enable single-node-bluestore on riscv64-linux
Date: Sun, 06 Sep 2026 18:56:50 +0000
Message-ID: <560645.patch.c5e13294e9ef@nixpkgs.nixlore.dev>
In-Reply-To: <560645@nixpkgs.nixlore.dev>
References: <560645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560645/commits/c5e13294e9efa04c7fe3edd4c930908915ed1255
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1f75fd890eb5..e20d50a8a59d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -407,6 +407,7 @@ in
   );
   ceph-single-node-bluestore = runTestOn [
     "aarch64-linux"
+    "riscv64-linux"
     "x86_64-linux"
   ] ./ceph-single-node-bluestore.nix;
   certmgr = import ./certmgr.nix { inherit pkgs runTest; };
