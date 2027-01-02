From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] portmod: fix OpenMW version detection on Linux
Date: Sat, 02 Jan 2027 14:11:29 +0000
Message-ID: <610635.patch.a38178678a9e@nixpkgs.nixlore.dev>
In-Reply-To: <610635@nixpkgs.nixlore.dev>
References: <610635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610635/commits/a38178678a9eb6d9aed5ab25b66baa5d1d1f3ef2
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portmod/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/po/portmod/package.nix b/pkgs/by-name/po/portmod/package.nix
index 7e75fb7240c8..6df4021586b2 100644
--- a/pkgs/by-name/po/portmod/package.nix
+++ b/pkgs/by-name/po/portmod/package.nix
@@ -135,6 +135,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "--set-default"
     "OPENMW_VERSION_FILE"
     "${openmw}/Applications/OpenMW.app/Contents/Resources/resources/version"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "--set-default"
+    "OPENMW_VERSION_FILE"
+    "${openmw}/share/openmw/resources/version"
   ];
 
   pythonImportsCheck = [
