From: "Ari Prakash" <git@ari.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitstatus.romkatv_libgit2: disable clang 23+ compile error
Date: Tue, 29 Dec 2026 21:50:49 +0000
Message-ID: <609150.patch.b0099962ab34@nixpkgs.nixlore.dev>
In-Reply-To: <609150@nixpkgs.nixlore.dev>
References: <609150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609150/commits/b0099962ab341ce9fcd06521c4be961391ff7fc0
X-GitHub-Login: ariscript
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229215049.p4kQ8GGGgAiqUDDAPDCWTaT2cGPW3ty9--Gz06AW3hA@z>

---
 pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix b/pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix
index b55ff0126953..13fe9ddaa8f1 100644
--- a/pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix
+++ b/pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix
@@ -29,6 +29,16 @@ libgit2.overrideAttrs (oldAttrs: {
     "-DZERO_NSEC=ON"
   ];
 
+  # silence new error from clang 23+
+  env = 
+  let 
+    oldEnv = oldAttrs.env or {};
+  in
+  oldEnv // {
+    NIX_CFLAGS_COMPILE = (oldEnv.NIX_CFLAGS_COMPILE or "")
+      + "-Wno-error=incompatible-pointer-types";
+  };
+
   # this is a heavy fork of the original libgit2
   # the original checkPhase does not work for this fork
   doCheck = false;
