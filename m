From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] nix: clean up stale conditional for 2.34
Date: Wed, 30 Dec 2026 17:16:42 +0000
Message-ID: <609506.patch.9b1705654e77@nixpkgs.nixlore.dev>
In-Reply-To: <609506@nixpkgs.nixlore.dev>
References: <609506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609506/commits/9b1705654e7733f88ce8625baa669e41dd12910f
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nix/modular/src/libutil-tests/package.nix          | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/package-management/nix/modular/src/libutil-tests/package.nix b/pkgs/tools/package-management/nix/modular/src/libutil-tests/package.nix
index 92a8ec9c8bf4..3e66048bb3b9 100644
--- a/pkgs/tools/package-management/nix/modular/src/libutil-tests/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libutil-tests/package.nix
@@ -37,13 +37,9 @@ mkMesonExecutable (finalAttrs: {
   mesonFlags = [
   ];
 
-  excludedTestPatterns =
-    lib.optionals (lib.versions.majorMinor version == "2.34") [
-      "fchmodatTryNoFollow.fallbackWithoutProc"
-    ]
-    ++ lib.optionals (lib.versionAtLeast version "2.36pre") [
-      "Root*"
-    ];
+  excludedTestPatterns = lib.optionals (lib.versionAtLeast version "2.36pre") [
+    "Root*"
+  ];
 
   passthru = {
     tests = {
