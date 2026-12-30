From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yb: 0.7.2 -> 0.9.0
Date: Wed, 30 Dec 2026 07:08:00 +0000
Message-ID: <609323.patch.6b784d0e2c50@nixpkgs.nixlore.dev>
In-Reply-To: <609323@nixpkgs.nixlore.dev>
References: <609323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609323/commits/6b784d0e2c50969123251d6a84aba2c706e1e8f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yb/yb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yb/yb/package.nix b/pkgs/by-name/yb/yb/package.nix
index 1e78f956c7ae..922835436e3c 100644
--- a/pkgs/by-name/yb/yb/package.nix
+++ b/pkgs/by-name/yb/yb/package.nix
@@ -14,18 +14,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "yb";
-  version = "0.7.2";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "douzebis";
     repo = "yb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3PspMWi61nlSaTlQTH9/wQkkklKp3xOA0rC14cXPdeI=";
+    hash = "sha256-AauK4GZlQqKq2L0V9d38FP+q8fqZ1v9FANV7D0XODZc=";
   };
 
   cargoRoot = "rust";
 
-  cargoHash = "sha256-s4CtsFNv9iDsoZzDQ1tFbTCVGOsev7e2Neo21FMKMsE=";
+  cargoHash = "sha256-hzXarYmjz6WcJszAqKhk+bsNIB22SnKW47Vn7ydDlGk=";
 
   # Build and test only the yb crate (not the yb-piv-harness test harness,
   # which requires a virtual smart card and runs in the NixOS VM test below).
