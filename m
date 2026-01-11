From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] protontricks: support all Linux platforms
Date: Sun, 11 Jan 2026 05:18:52 +0000
Message-ID: <478929.patch.10bf1482b991@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/10bf1482b9911154c5d226e3e339f77d40bd7a3a
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protontricks/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pr/protontricks/package.nix b/pkgs/by-name/pr/protontricks/package.nix
index 9e69231ad518..771e8d87634d 100644
--- a/pkgs/by-name/pr/protontricks/package.nix
+++ b/pkgs/by-name/pr/protontricks/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   python3Packages,
   fetchFromGitHub,
   replaceVars,
@@ -100,7 +101,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # bubblewrap requires unprivileged user namespaces, which means this fails in some environments
     # with hardened kernels or restrictive distros, such as GitHub Actions (Ubuntu 24.04).
     "test_get_runtime_library_paths"
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isAarch64 [ "test_find_compat_tool_not_arm64" ];
 
   pythonImportsCheck = [ "protontricks" ];
 
@@ -112,9 +114,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     changelog = "https://github.com/Matoking/protontricks/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ kira-bruneau ];
-    platforms = [
-      "x86_64-linux"
-      "i686-linux"
-    ];
+    platforms = lib.platforms.linux;
   };
 })
