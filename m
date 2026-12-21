From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyslurm: mark broken on slurm version mismatch
Date: Mon, 21 Dec 2026 12:11:41 +0000
Message-ID: <605485.patch.31886fe3ae1f@nixpkgs.nixlore.dev>
In-Reply-To: <605485@nixpkgs.nixlore.dev>
References: <605485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605485/commits/31886fe3ae1fca68a525144cd18026b5873edd11
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/pyslurm/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pyslurm/default.nix b/pkgs/development/python-modules/pyslurm/default.nix
index 166324f5e57c..7dbf341df233 100644
--- a/pkgs/development/python-modules/pyslurm/default.nix
+++ b/pkgs/development/python-modules/pyslurm/default.nix
@@ -39,5 +39,9 @@ buildPythonPackage (finalAttrs: {
     description = "Python bindings to Slurm";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
+    # setup.py rejects any Slurm release other than the one it was written for
+    broken =
+      lib.versions.majorMinor finalAttrs.version
+      != lib.versions.majorMinor (lib.replaceStrings [ "-" ] [ "." ] slurm.version);
   };
 })
