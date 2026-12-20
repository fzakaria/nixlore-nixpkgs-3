From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] protontricks: support all Linux platforms
Date: Sun, 20 Dec 2026 20:18:33 +0000
Message-ID: <605185.patch.31c194c1251f@nixpkgs.nixlore.dev>
In-Reply-To: <605185@nixpkgs.nixlore.dev>
References: <605185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605185/commits/31c194c1251fbf2b5a3ace946ab1bb152b36be00
X-GitHub-Login: keenanweaver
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
