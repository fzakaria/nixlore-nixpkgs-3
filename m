From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-discovery: undo rebuild on Linux
Date: Tue, 15 Dec 2026 00:16:53 +0000
Message-ID: <602582.patch.f61c97c401d7@nixpkgs.nixlore.dev>
In-Reply-To: <602582@nixpkgs.nixlore.dev>
References: <602582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602582/commits/f61c97c401d7daf14c9f832e51b1139117ab0df0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-discovery/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-discovery/default.nix b/pkgs/development/python-modules/python-discovery/default.nix
index 8b9a26bfe820..954f0c2cb9aa 100644
--- a/pkgs/development/python-modules/python-discovery/default.nix
+++ b/pkgs/development/python-modules/python-discovery/default.nix
@@ -50,10 +50,10 @@ buildPythonPackage (finalAttrs: {
     vermin
   ];
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+  disabledTests = if stdenv.hostPlatform.isDarwin then [
     # PermissionError: [Errno 13] Permission denied
     "test_shim_unsearchable_directory_is_skipped"
-  ];
+  ] else null;
 
   meta = {
     description = "Python interpreter discovery";
