From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uiua-unstable: 0.20.0-dev.2 -> 0.20.0-dev.3
Date: Sat, 19 Dec 2026 12:59:14 +0000
Message-ID: <604640.patch.9cc34c0e0f85@nixpkgs.nixlore.dev>
In-Reply-To: <604640@nixpkgs.nixlore.dev>
References: <604640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604640/commits/9cc34c0e0f853399f1e1c23ac34ba67ebac3472d
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/uiua-lang/uiua/blob/refs/tags/0.20.0-dev.3/changelog.md
Diff: https://github.com/uiua-lang/uiua/compare/0.20.0-dev.2...0.20.0-dev.3
---
 pkgs/by-name/ui/uiua/package.nix  | 5 +++++
 pkgs/by-name/ui/uiua/unstable.nix | 6 +++---
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ui/uiua/package.nix b/pkgs/by-name/ui/uiua/package.nix
index 0e9ef3909834..0d0faeb1f01d 100644
--- a/pkgs/by-name/ui/uiua/package.nix
+++ b/pkgs/by-name/ui/uiua/package.nix
@@ -85,6 +85,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  env = {
+    # required by tests to use the `locale` function
+    LANG = "en_US.UTF-8";
+  };
+
   passthru.updateScript = versionInfo.updateScript;
   passthru.tests.run =
     runCommand "uiua-test-run" { nativeBuildInputs = [ finalAttrs.finalPackage ]; }
diff --git a/pkgs/by-name/ui/uiua/unstable.nix b/pkgs/by-name/ui/uiua/unstable.nix
index 07ad858ce894..38e4def2b483 100644
--- a/pkgs/by-name/ui/uiua/unstable.nix
+++ b/pkgs/by-name/ui/uiua/unstable.nix
@@ -1,8 +1,8 @@
 rec {
-  version = "0.20.0-dev.2";
+  version = "0.20.0-dev.3";
   tag = version;
-  hash = "sha256-BdqS2FG5gPD9C45KVjDGECVKV8VQ20qQgYYd8T3w2Jg=";
-  cargoHash = "sha256-IEQ/GGMtBzWgxalgIGOszybn8Yt96I5CwRjPPo9H0fU=";
+  hash = "sha256-D/Sq2kREuLBjHAjhwP6g6s58tbgd0lyvGMdRp5aPIVo=";
+  cargoHash = "sha256-QylEg9PM/z3LAhABhNV++B4s5jm+SM7iT7V+rAUQ5UY=";
   updateScript = ./update-unstable.sh;
   patches = [ ./0001-no-network-test.patch ];
   postPatch = ''
