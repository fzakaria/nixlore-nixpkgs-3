From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] the-legend-of-edgar: fix darwin build
Date: Sat, 26 Dec 2026 03:14:57 +0000
Message-ID: <607486.patch.3e4ef48f5305@nixpkgs.nixlore.dev>
In-Reply-To: <607486@nixpkgs.nixlore.dev>
References: <607486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607486/commits/3e4ef48f53052c2b89b38a717152efed8229c21f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/th/the-legend-of-edgar/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/th/the-legend-of-edgar/package.nix b/pkgs/by-name/th/the-legend-of-edgar/package.nix
index 3c06700e07f6..430ba9bf5a99 100644
--- a/pkgs/by-name/th/the-legend-of-edgar/package.nix
+++ b/pkgs/by-name/th/the-legend-of-edgar/package.nix
@@ -23,6 +23,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-8Q2R6DrDb8ajWeewp10NlDYPPOu7HOl4LxO6DluitWQ=";
   };
 
+  # clang ≥23 lists SDKSettings.json as the first dependency on darwin
+  postPatch = ''
+    substituteInPlace makefile \
+      --replace-fail '$(DEFINES) -c -o $@ $<' '$(DEFINES) -c -o $@ $(filter %.c,$^)'
+  '';
+
   strictDeps = true;
   enableParallelBuilding = true;
   __structuredAttrs = true;
