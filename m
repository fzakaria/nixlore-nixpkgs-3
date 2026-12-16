From: "aciddemon" <15729021+AcidDemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireshark: make source hash reproducible
Date: Wed, 16 Dec 2026 16:44:32 +0000
Message-ID: <603264.patch.1b1bf5679dce@nixpkgs.nixlore.dev>
In-Reply-To: <603264@nixpkgs.nixlore.dev>
References: <603264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603264/commits/1b1bf5679dcef8603d85608f006474f43d3c508c
X-GitHub-Login: AcidDemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wireshark/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wireshark/package.nix b/pkgs/by-name/wi/wireshark/package.nix
index ea4122aafed4..2f2725d8f226 100644
--- a/pkgs/by-name/wi/wireshark/package.nix
+++ b/pkgs/by-name/wi/wireshark/package.nix
@@ -57,7 +57,6 @@
 let
   isAppBundle = withQt && stdenv.hostPlatform.isDarwin;
 in
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "wireshark-${if withQt then "qt" else "cli"}";
   version = "4.6.10";
@@ -72,6 +71,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "wireshark";
     tag = "v${finalAttrs.version}";
     hash = "sha256-+fC9LSCBuQsA6c3rXfOXvm7ICU3u1K7hgupPWJgjD0E=";
+    postFetch = ''
+      sed -i "/^GIT_EXPORT_SUBST_D = /s/'.*'/'tag: v${finalAttrs.version}'/" $out/tools/make-version.py
+    '';
   };
 
   patches = [
