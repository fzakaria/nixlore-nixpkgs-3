From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] font-smc-raghumalayalamsans: fix description
Date: Wed, 30 Dec 2026 22:59:18 +0000
Message-ID: <609599.patch.5bf610b68068@nixpkgs.nixlore.dev>
In-Reply-To: <609599@nixpkgs.nixlore.dev>
References: <609599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609599/commits/5bf610b680688ada6197afcf5c393d1ab4046e19
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/fo/font-smc-raghumalayalamsans/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/font-smc-raghumalayalamsans/package.nix b/pkgs/by-name/fo/font-smc-raghumalayalamsans/package.nix
index 956ed7fa53a0..866c727aa660 100644
--- a/pkgs/by-name/fo/font-smc-raghumalayalamsans/package.nix
+++ b/pkgs/by-name/fo/font-smc-raghumalayalamsans/package.nix
@@ -23,7 +23,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ installFonts ];
 
   meta = {
-    description = "A collaborative effort of Hussain K H, Prof. R. K. Joshi (TypeFont Design Director), Mr. Rajith Kumar K. M. (TypeFont Designer), assisted by Mr. Nirmal Biswas, Ms. Jui Mhatre and Ms. Supriya Kharkar at C-DAC Mumbai. This is the last version maintained by SMC";
+    description = "Malayalam sans-serif font originally designed at C-DAC Mumbai";
+    longDescription = ''
+      RaghuMalayalamSans is a collaborative effort of Hussain K H,
+      Prof. R. K. Joshi (typefont design director) and Rajith Kumar K. M.
+      (typefont designer), assisted by Nirmal Biswas, Jui Mhatre and
+      Supriya Kharkar at C-DAC Mumbai.
+
+      This is the last version maintained by SMC.
+    '';
     homepage = "https://smc.org.in/fonts/raghumalayalamsans";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
