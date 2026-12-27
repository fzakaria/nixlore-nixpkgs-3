From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kestra: 2.1.0 -> 2.1.0
Date: Sun, 27 Dec 2026 22:22:14 +0000
Message-ID: <608244.patch.4031b6b5f9ae@nixpkgs.nixlore.dev>
In-Reply-To: <608244@nixpkgs.nixlore.dev>
References: <608244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608244/commits/4031b6b5f9aed0a1591f2d06bcd08e2cd000c8dc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kestra/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/kestra/default.nix b/pkgs/development/python-modules/kestra/default.nix
index 4fb2fd5a8aef..8f0ddb70a981 100644
--- a/pkgs/development/python-modules/kestra/default.nix
+++ b/pkgs/development/python-modules/kestra/default.nix
@@ -25,9 +25,8 @@ buildPythonPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "kestra-io";
     repo = "libs";
-    # No tags for 2.0.0. This is the commit corresponding to 2.0.0 on PyPI
-    rev = "b21cb7bde0ab77755d617cccc46dab4db631fdcf";
-    hash = "sha256-TdlztAih/SZdl3UWa/+SLwFGJ9lbQYcHC7moiUIcaOU=";
+    tag = "v${finalAttrs.version}";
+    hash = "";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python";
