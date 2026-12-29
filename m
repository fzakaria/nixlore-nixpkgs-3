From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] portmod: fix OpenMW version detection on Linux
Date: Tue, 29 Dec 2026 13:51:52 +0000
Message-ID: <608937.patch.fd74db5006cb@nixpkgs.nixlore.dev>
In-Reply-To: <608937@nixpkgs.nixlore.dev>
References: <608937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608937/commits/fd74db5006cbcf5e59c7edff55d5cc3b0a134544
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portmod/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/po/portmod/package.nix b/pkgs/by-name/po/portmod/package.nix
index 0e454c5bbae4..16be01444ff6 100644
--- a/pkgs/by-name/po/portmod/package.nix
+++ b/pkgs/by-name/po/portmod/package.nix
@@ -134,6 +134,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "--set-default"
     "OPENMW_VERSION_FILE"
     "${openmw}/Applications/OpenMW.app/Contents/Resources/resources/version"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "--set-default"
+    "OPENMW_VERSION_FILE"
+    "${openmw}/share/openmw/resources/version"
   ];
 
   pyproject = true;
