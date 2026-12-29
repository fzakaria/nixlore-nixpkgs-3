From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python3Packages.loca: fix build with Python 3.15
Date: Tue, 29 Dec 2026 10:23:51 +0000
Message-ID: <608869.patch.3c74c860763b@nixpkgs.nixlore.dev>
In-Reply-To: <608869@nixpkgs.nixlore.dev>
References: <608869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608869/commits/3c74c860763badfeb889ffbe43c8a792da0d2e06
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229102351.fPiDLArb6LWnI4K9mUm11OMecw18LKDO841VJVuT48Q@z>

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/development/python-modules/loca/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/loca/default.nix b/pkgs/development/python-modules/loca/default.nix
index 5a0cd43aa06e..beac786efc07 100644
--- a/pkgs/development/python-modules/loca/default.nix
+++ b/pkgs/development/python-modules/loca/default.nix
@@ -17,6 +17,13 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-D/FkukYDAqwwa412lFKVoDb9f+BO/yzDtwE1PniN0tA=";
   };
 
+  # platform.java_ver was removed in Python 3.15 and only matters on Jython
+  postPatch = ''
+    substituteInPlace loca/__init__.py \
+      --replace-fail "import java_ver, system" "import system" \
+      --replace-fail "java_ver(osinfo=(system(), ''', '''))[-1][0]" "system()"
+  '';
+
   build-system = [ flit-core_3 ];
 
   doCheck = false; # all checks are static analyses
