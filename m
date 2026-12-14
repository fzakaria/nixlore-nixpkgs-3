From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-discovery: skip failing test on darwin
Date: Mon, 14 Dec 2026 19:42:29 +0000
Message-ID: <602444.patch.52bdb634e61f@nixpkgs.nixlore.dev>
In-Reply-To: <602444@nixpkgs.nixlore.dev>
References: <602444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602444/commits/52bdb634e61f3871916b8cdfc5c71fbbc4530cd6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
