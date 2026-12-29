From: "Ari Prakash" <git@ari.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitstatus.romkatv_libgit2: fmt
Date: Tue, 29 Dec 2026 21:50:50 +0000
Message-ID: <609150.patch.bf5a9cf15acc@nixpkgs.nixlore.dev>
In-Reply-To: <609150@nixpkgs.nixlore.dev>
References: <609150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609150/commits/bf5a9cf15accd37d118e381c93683401f692fa6c
X-GitHub-Login: ariscript
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix b/pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix
index 13fe9ddaa8f1..74461fa5de66 100644
--- a/pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix
+++ b/pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix
@@ -30,14 +30,14 @@ libgit2.overrideAttrs (oldAttrs: {
   ];
 
   # silence new error from clang 23+
-  env = 
-  let 
-    oldEnv = oldAttrs.env or {};
-  in
-  oldEnv // {
-    NIX_CFLAGS_COMPILE = (oldEnv.NIX_CFLAGS_COMPILE or "")
-      + "-Wno-error=incompatible-pointer-types";
-  };
+  env =
+    let
+      oldEnv = oldAttrs.env or { };
+    in
+    oldEnv
+    // {
+      NIX_CFLAGS_COMPILE = (oldEnv.NIX_CFLAGS_COMPILE or "") + "-Wno-error=incompatible-pointer-types";
+    };
 
   # this is a heavy fork of the original libgit2
   # the original checkPhase does not work for this fork
