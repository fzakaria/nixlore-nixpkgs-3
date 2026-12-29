From: "ash" <x-hv2j5m@keysmash.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unicode-paracode: fix build by disabling `pythonMetadataCheckHook`
Date: Tue, 29 Dec 2026 17:28:52 +0000
Message-ID: <609031.patch.d49c12e7d703@nixpkgs.nixlore.dev>
In-Reply-To: <609031@nixpkgs.nixlore.dev>
References: <609031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609031/commits/d49c12e7d7036f1a021b102486d269b45a0ac74b
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unicode-paracode/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/un/unicode-paracode/package.nix b/pkgs/by-name/un/unicode-paracode/package.nix
index ffd7de1ce02d..b008c373d6ba 100644
--- a/pkgs/by-name/un/unicode-paracode/package.nix
+++ b/pkgs/by-name/un/unicode-paracode/package.nix
@@ -19,6 +19,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-4u/tp+KQMfgo8zS4INB8MJBOLgHqMBj3Tk2yj7Sp3YU=";
   };
 
+  dontCheckPythonMetadata = true; # package is "unicode" not "unicode-paracode" https://github.com/NixOS/nixpkgs/issues/608011
+
   nativeBuildInputs = [ installShellFiles ];
 
   build-system = with python3Packages; [ setuptools ];
