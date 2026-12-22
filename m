From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zig.fetchDeps: add tests
Date: Tue, 22 Dec 2026 15:27:30 +0000
Message-ID: <606006.patch.ecd12795d364@nixpkgs.nixlore.dev>
In-Reply-To: <606006@nixpkgs.nixlore.dev>
References: <606006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606006/commits/ecd12795d364144e02b189cdcc3e19d79d6cd9f0
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/fetcher.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/compilers/zig/fetcher.nix b/pkgs/development/compilers/zig/fetcher.nix
index 24bf90b11390..e4a2afa9b967 100644
--- a/pkgs/development/compilers/zig/fetcher.nix
+++ b/pkgs/development/compilers/zig/fetcher.nix
@@ -1,4 +1,5 @@
 {
+  pkgs,
   lib,
   zig,
   stdenvNoCC,
@@ -74,5 +75,13 @@ lib.extendMkDerivation {
         mv "$ZIG_GLOBAL_CACHE_DIR/p" "$out"
         runHook postInstall
       '';
+
+      passthru.tests = {
+        ly-zig-deps = pkgs.ly.zigDeps;
+        zls-zig-deps = pkgs.zls.zigDeps;
+        cubyz-zig-deps = pkgs.cubyz.zigDeps;
+        odiff-zig-deps = pkgs.odiff.zigDeps;
+        flow-control-zig-deps = pkgs.flow-control.zigDeps;
+      };
     };
 }
