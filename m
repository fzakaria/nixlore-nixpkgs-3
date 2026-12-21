From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] rastertoezpl: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:57:19 +0000
Message-ID: <605554.patch.099021ad37b2@nixpkgs.nixlore.dev>
In-Reply-To: <605554@nixpkgs.nixlore.dev>
References: <605554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605554/commits/099021ad37b2e291ab965534f644475bbf3e6bc4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ra/rastertoezpl/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ra/rastertoezpl/package.nix b/pkgs/by-name/ra/rastertoezpl/package.nix
index 58a037ab2929..9853cbdd39b6 100644
--- a/pkgs/by-name/ra/rastertoezpl/package.nix
+++ b/pkgs/by-name/ra/rastertoezpl/package.nix
@@ -15,11 +15,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-iBhM8Mht/XncWU75cd485WK5GZtJNv78yMsFsD0eKWQ=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [ cups ];
 
   configureFlags = [
     "--datarootdir=${placeholder "out"}/share"
     "PPDDIR=${placeholder "out"}/share/cups/model"
+    "CUPS_CONFIG=${lib.getExe' (lib.getDev cups) "cups-config"}"
   ];
 
   postInstall = ''
