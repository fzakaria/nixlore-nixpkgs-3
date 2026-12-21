From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] blast-bin: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:44:04 +0000
Message-ID: <605545.patch.eb1ab51bf590@nixpkgs.nixlore.dev>
In-Reply-To: <605545@nixpkgs.nixlore.dev>
References: <605545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605545/commits/eb1ab51bf590e697810be0edc2bdd5669ea4a2da
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/bl/blast-bin/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/bl/blast-bin/package.nix b/pkgs/by-name/bl/blast-bin/package.nix
index a6a5151ac050..393ddb50a5d6 100644
--- a/pkgs/by-name/bl/blast-bin/package.nix
+++ b/pkgs/by-name/bl/blast-bin/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   python3,
   perl,
   blast,
@@ -36,9 +37,13 @@ in
 stdenv.mkDerivation {
   inherit pname version src;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of get_species_taxids.sh
     python3
     perl
   ]
