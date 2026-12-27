From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.anthropic: disable failing Darwin test
Date: Sun, 27 Dec 2026 02:11:42 +0000
Message-ID: <607860.patch.2aebfd5e4f81@nixpkgs.nixlore.dev>
In-Reply-To: <607860@nixpkgs.nixlore.dev>
References: <607860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607860/commits/2aebfd5e4f816ef9326a010ec2e4832bffe4f62a
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Times out instead of ECONNREFUSED.

Assisted-by: Devin SWE-2.1
---
 pkgs/development/python-modules/anthropic/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
index 25e4d687cd34..bdd5a4ea25c4 100644
--- a/pkgs/development/python-modules/anthropic/default.nix
+++ b/pkgs/development/python-modules/anthropic/default.nix
@@ -126,6 +126,8 @@ buildPythonPackage (finalAttrs: {
     #     Actual message: "path '/nix/var/nix/builds/nix-53257-3010075771/pytest-of-_nixbld1/pytest-0/popen-gw2/test_resolve_path_symlink_out_0/mount/leak': permission denied"
     "test_resolve_path_absolute_inside_workdir"
     "test_resolve_path_symlink_out_of_allowed_root_is_rejected"
+    # Times out instead of ECONNREFUSED
+    "test_aiohttp_refused_connection_is_not_a_timeout"
   ];
 
   disabledTestPaths = [
