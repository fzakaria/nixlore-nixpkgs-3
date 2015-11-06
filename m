From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] Add a flag for buildfarms, to turn off the abiCompatiblePatches while running the quick-fixes.
Date: Fri, 06 Nov 2015 22:10:50 +0000
Message-ID: <10851.patch.9f6ccacee00a@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851/commits/9f6ccacee00ac52aeb74995c4dbb62c2516431eb
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 26438438a03b..e3a3b872a38d 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -45,6 +45,16 @@
   # to apply security fixes to a few packages which would be compiled, and
   # to patch any of their dependencies, to have a fast turn-around.
 , quickfixPackages ? null
+
+  # When a set of quickfix packages is defined, this flag is used to enable
+  # patching packages which are depending on the packages which are updated
+  # in the quickfix packages.
+  #
+  # This flag highly recommend to be `true` on a user/server system, while
+  # it is suggested to set it to `false` on buildfarms, as we do not want to
+  # distribute, and use space for all the variants of the patched packages,
+  # on the buildfarm servers.
+, doPatchWithDependencies ? true
 }:
 
 
@@ -344,7 +354,8 @@ let
           '';
 
     in
-      abifix;
+      if doPatchWithDependencies then abifix
+      else onefix;
 
 in
   maybeApplyAbiCompatiblePatches pkgs
