From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.inkcut: disable pythonMetadataCheckHook
Date: Wed, 30 Dec 2026 13:17:52 +0000
Message-ID: <609423.patch.69a6321998fc@nixpkgs.nixlore.dev>
In-Reply-To: <609423@nixpkgs.nixlore.dev>
References: <609423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609423/commits/69a6321998fca890b23730c33903981f5e32e007
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

until https://github.com/inkcut/inkcut/issues/461

part of #608011
---
 pkgs/by-name/in/inkcut/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/inkcut/package.nix b/pkgs/by-name/in/inkcut/package.nix
index 11dce158d80a..8edc00004fd4 100644
--- a/pkgs/by-name/in/inkcut/package.nix
+++ b/pkgs/by-name/in/inkcut/package.nix
@@ -1,8 +1,8 @@
 {
+  cups,
+  fetchFromGitHub,
   lib,
   python3,
-  fetchFromGitHub,
-  cups,
   qt6,
 }:
 
@@ -21,6 +21,11 @@ python3.pkgs.buildPythonApplication rec {
   postPatch = ''
     substituteInPlace inkcut/device/transports/printer/plugin.py \
       --replace-fail ", 'lpr', " ", '${cups}/bin/lpr', "
+
+    # Until https://github.com/inkcut/inkcut/issues/461
+    # is resolved (likely next post-2.1.8 release)
+    substituteInPlace inkcut/__init__.py \
+      --replace-fail "2.2.0" "2.1.8"
   '';
 
   nativeBuildInputs = [ qt6.wrapQtAppsHook ];
