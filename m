From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.prometheus-client: 0.25.0 -> 0.27.0
Date: Thu, 31 Dec 2026 14:25:36 +0000
Message-ID: <609309.c8256610277@nixpkgs.nixlore.dev>
In-Reply-To: <609309@nixpkgs.nixlore.dev>
References: <609309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609309#issuecomment-8256610277
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231142536.wCsG2YdIf5Lj9EY4u-tiiDsbgN4PKW8J2IFtn2BAwQU@z>

This fixes fritz-exporter:
```patch
From 36bd928479aab51af6721906a95b863deb223d49 Mon Sep 17 00:00:00 2001
From: Marie Ramlow <marie@marie.cologne>
Date: Thu, 31 Dec 2026 15:22:02 +0100
Subject: [PATCH] fritz-exporter: fix build with prometheus-client 0.27.0

---
 pkgs/by-name/fr/fritz-exporter/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/fr/fritz-exporter/package.nix b/pkgs/by-name/fr/fritz-exporter/package.nix
index 1d7bf89630ff..180bfae2ae9c 100644
--- a/pkgs/by-name/fr/fritz-exporter/package.nix
+++ b/pkgs/by-name/fr/fritz-exporter/package.nix
@@ -1,22 +1,31 @@
 {
   lib,
   python3Packages,
   fetchFromGitHub,
   versionCheckHook,
+  fetchpatch,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fritz-exporter";
   version = "4.1.0";
   pyproject = true;
 
+  patches = [
+    (fetchpatch {
+      name = "Fix-prometheus-client-0.27.patch";
+      url = "https://github.com/pdreker/fritz_exporter/commit/7d8ff176449889dab34360afb1bffe657305f29e.patch";
+      hash = "sha256-twtFTVkPoZi9yVLYgIVZ+cIhJvo8WpLIaVcAuM8bRII=";
+    })
+  ];
+
   src = fetchFromGitHub {
     owner = "pdreker";
     repo = "fritz_exporter";
     tag = "fritzexporter-v${finalAttrs.version}";
     hash = "sha256-zGWCaBT4QUBULeXo6+CXqMgktPwXoTj2V50LDOvm9+Q=";
   };
 
   postPatch = ''
     # don't test coverage
     sed -i "/^addopts/d" pyproject.toml
-- 
2.56.1
```
