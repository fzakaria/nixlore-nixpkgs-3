From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fritz-exporter: fix build with prometheus-client 0.27.0
Date: Wed, 30 Dec 2026 06:25:37 +0000
Message-ID: <609309.patch.54e1a1f6fbb0@nixpkgs.nixlore.dev>
In-Reply-To: <609309@nixpkgs.nixlore.dev>
References: <609309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609309/commits/54e1a1f6fbb0bd9ab975c46cc88b35a0b9d10d91
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230062537.ZYvT5c9EtpK_0cwCc5Pi8F9DyQ_SIjnOGeVuwEOlb0Q@z>

---
 pkgs/by-name/fr/fritz-exporter/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/fr/fritz-exporter/package.nix b/pkgs/by-name/fr/fritz-exporter/package.nix
index 1d7bf89630ff..41e3e15f952e 100644
--- a/pkgs/by-name/fr/fritz-exporter/package.nix
+++ b/pkgs/by-name/fr/fritz-exporter/package.nix
@@ -3,6 +3,7 @@
   python3Packages,
   fetchFromGitHub,
   versionCheckHook,
+  fetchpatch,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -10,6 +11,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "4.1.0";
   pyproject = true;
 
+  patches = [
+    (fetchpatch {
+      name = "Fix-prometheus-client-0.27.patch";
+      url = "https://github.com/pdreker/fritz_exporter/commit/47b5d57894b95cf4769831b3c28497d2ec4b81de.patch";
+      hash = "sha256-twtFTVkPoZi9yVLYgIVZ+cIhJvo8WpLIaVcAuM8bRII=";
+    })
+  ];
+
   src = fetchFromGitHub {
     owner = "pdreker";
     repo = "fritz_exporter";
