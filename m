From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] dex2jar: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:33:40 +0000
Message-ID: <605498.patch.fbc8a49b9ef7@nixpkgs.nixlore.dev>
In-Reply-To: <605498@nixpkgs.nixlore.dev>
References: <605498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605498/commits/fbc8a49b9ef78f0e641d13d895eba9484fd35103
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/de/dex2jar/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/de/dex2jar/package.nix b/pkgs/by-name/de/dex2jar/package.nix
index b157135508a1..64c1cba5dd86 100644
--- a/pkgs/by-name/de/dex2jar/package.nix
+++ b/pkgs/by-name/de/dex2jar/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  bashNonInteractive,
   jre,
   makeWrapper,
   unzip,
@@ -16,11 +17,17 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-7nxF6zwdJHSmFF2NRH5lGnNqItlmS209O+WlqBfdojo=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     unzip
   ];
 
+  # Shebangs of the d2j scripts
+  buildInputs = [ bashNonInteractive ];
+
   postPatch = ''
     rm *.bat
     chmod +x *.sh
