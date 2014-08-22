From: "System administrator" <robberer@freakmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix acoustid-fingerprinter binary path
Date: Fri, 22 Aug 2014 06:48:41 +0000
Message-ID: <3717.patch.0a242fc9ad98@nixpkgs.nixlore.dev>
In-Reply-To: <3717@nixpkgs.nixlore.dev>
References: <3717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3717/commits/0a242fc9ad983ed495ef81ce44d902b5c2a83e45
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/picard/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/picard/default.nix b/pkgs/applications/audio/picard/default.nix
index 1ce09a6dd884..07753216d3c3 100644
--- a/pkgs/applications/audio/picard/default.nix
+++ b/pkgs/applications/audio/picard/default.nix
@@ -13,7 +13,7 @@ pythonPackages.buildPythonPackage rec {
   };
 
   postPatch = let
-    fpr = "${acoustidFingerprinter}/bin/acoustid_fpcalc";
+    fpr = "${acoustidFingerprinter}/bin/acoustid-fingerprinter";
   in ''
     sed -ri -e 's|(TextOption.*"acoustid_fpcalc"[^"]*")[^"]*|\1${fpr}|' \
       picard/ui/options/fingerprinting.py
