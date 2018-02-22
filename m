From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos: version: produce a warning when no `stateVersion` is explicitly set
Date: Thu, 22 Feb 2018 21:46:39 +0000
Message-ID: <35366.patch.ce37e1377f3d@nixpkgs.nixlore.dev>
In-Reply-To: <35366@nixpkgs.nixlore.dev>
References: <35366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35366/commits/ce37e1377f3d156ffc170d40b74881366493f6c1
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/version.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
index 6af584250a70..275e17f0ce0c 100644
--- a/nixos/modules/misc/version.nix
+++ b/nixos/modules/misc/version.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, ... }:
+{ options, config, lib, pkgs, ... }:
 
 with lib;
 
@@ -78,6 +78,11 @@ in
 
   config = {
 
+    warnings = lib.optional (options.system.stateVersion.highestPrio == 1001) ''
+      You don't have `system.stateVersion` explicitly set. Expect things to break.
+      See release notes and grep for "stateVersion" in `nixpkgs/nixos` tree.
+    '';
+
     system.nixos = {
       # These defaults are set here rather than up there so that
       # changing them would not rebuild the manual
