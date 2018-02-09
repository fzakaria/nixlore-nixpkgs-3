From: "SJ Walters" <dev.Walters.SJ@dev.bwater.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix broken URL for pinentry patch.
Date: Fri, 09 Feb 2018 20:44:41 +0000
Message-ID: <34780.patch.975a94a1f988@nixpkgs.nixlore.dev>
In-Reply-To: <34780@nixpkgs.nixlore.dev>
References: <34780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34780/commits/975a94a1f98810062382b7f8c118f21ec84e47f1
X-GitHub-Login: sjwalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pinentry/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
index 0d957fc97e08..2734e105c263 100644
--- a/pkgs/tools/security/pinentry/default.nix
+++ b/pkgs/tools/security/pinentry/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
 
   patches = lib.optionals (gtk2 != null) [
     (fetchpatch {
-       url = https://anonscm.debian.org/cgit/pkg-gnupg/pinentry.git/plain/debian/patches/0006-gtk2-Fix-a-problem-with-fvwm.patch;
+       url = https://salsa.debian.org/debian/pinentry/raw/a2d5f644e6fd439dd4b7dcc1b4a5f983471743d4/debian/patches/0006-gtk2-Fix-a-problem-with-fvwm.patch;
        sha256 = "1w3y4brqp74hy3fbfxqnqp6jf985bd6667ivy1crz50r3z9zsy09";
   })(fetchpatch {
        url = https://anonscm.debian.org/cgit/pkg-gnupg/pinentry.git/plain/debian/patches/0007-gtk2-When-X11-input-grabbing-fails-try-again-over-0..patch;
