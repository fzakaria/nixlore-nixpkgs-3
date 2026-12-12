From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] python3Packages.python-discovery: skip failing test on darwin
Date: Sat, 12 Dec 2026 15:20:15 +0000
Message-ID: <601400.patch.52bdb634e61f@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/52bdb634e61f3871916b8cdfc5c71fbbc4530cd6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152015.ah0juPmd2qE1RAla15RoPxWrrL2CnzBMjhCJBjBdokE@z>

---
 .../development/python-modules/python-discovery/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/python-discovery/default.nix b/pkgs/development/python-modules/python-discovery/default.nix
index 3132c05cb02e..8b9a26bfe820 100644
--- a/pkgs/development/python-modules/python-discovery/default.nix
+++ b/pkgs/development/python-modules/python-discovery/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -49,6 +50,11 @@ buildPythonPackage (finalAttrs: {
     vermin
   ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # PermissionError: [Errno 13] Permission denied
+    "test_shim_unsearchable_directory_is_skipped"
+  ];
+
   meta = {
     description = "Python interpreter discovery";
     changelog = "https://github.com/tox-dev/python-discovery/releases/tag/${finalAttrs.src.tag}";
