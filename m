From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] mediawiki: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:34:40 +0000
Message-ID: <605540.patch.6152f08a5add@nixpkgs.nixlore.dev>
In-Reply-To: <605540@nixpkgs.nixlore.dev>
References: <605540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605540/commits/6152f08a5add435b3ac061bd1897de31a832d62e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/me/mediawiki/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/me/mediawiki/package.nix b/pkgs/by-name/me/mediawiki/package.nix
index ecc64527600b..38aecb939c07 100644
--- a/pkgs/by-name/me/mediawiki/package.nix
+++ b/pkgs/by-name/me/mediawiki/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchurl,
   nixosTests,
+  bashNonInteractive,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -14,6 +15,13 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-x0mHzC2nyIw2RMEGomTMVYwwJvL5rWMqNGWSWvs6E5U=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    bashNonInteractive # Shebangs of the extension and maintenance scripts
+  ];
+
   patches = [
     # NixOS runs the update script on every start as we might need to run some migrations.
     # Normally this clears all active sessions, for usability we do not do that.
