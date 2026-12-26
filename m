From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] python3Packages.podman: fix URL comparison in tests
Date: Sat, 26 Dec 2026 20:32:11 +0000
Message-ID: <607759.patch.31234f6ea118@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/31234f6ea118821fcbf19f083a0c39a2143194cd
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply upstream URL normalization fix for tests.

Assisted-by: Devin SWE-2.1
---
 pkgs/development/python-modules/podman/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/podman/default.nix b/pkgs/development/python-modules/podman/default.nix
index 6a7a0319c444..82b3ce2bfb86 100644
--- a/pkgs/development/python-modules/podman/default.nix
+++ b/pkgs/development/python-modules/podman/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   fixtures,
   pytestCheckHook,
   requests,
@@ -24,6 +25,14 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-i4eWC1MyBdc+en3W3+4fdeDP79Z2hsk9SIg3PfG0mI0=";
   };
 
+  patches = [
+    # Compare URLs case-insensitively in tests: percent-encoded octets may use either case.
+    (fetchpatch {
+      url = "https://github.com/containers/podman-py/commit/649e91b8fd462d2c1fce54c1d905d3b11c41f7af.patch";
+      hash = "sha256-YC8hOE7z1SX7dqh71DkOk385H274Ws5trEyu6HofFGE=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
