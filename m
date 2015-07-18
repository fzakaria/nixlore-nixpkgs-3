From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/75] Use stdenv.shell instead of /bin/sh
Date: Sat, 18 Jul 2015 16:54:44 +0000
Message-ID: <8881.patch.40c1adf02640@nixpkgs.nixlore.dev>
In-Reply-To: <8881@nixpkgs.nixlore.dev>
References: <8881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8881/commits/40c1adf02640f3a2db6d97c236c499a0fed7b67f
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gnugrep/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/gnugrep/default.nix b/pkgs/tools/text/gnugrep/default.nix
index d03db13ed420..1529adf38500 100644
--- a/pkgs/tools/text/gnugrep/default.nix
+++ b/pkgs/tools/text/gnugrep/default.nix
@@ -28,9 +28,9 @@ stdenv.mkDerivation {
   postInstall =
     ''
       rm $out/bin/egrep $out/bin/fgrep
-      echo "#! /bin/sh" > $out/bin/egrep
+      echo "#! ${stdenv.shell}" > $out/bin/egrep
       echo "exec $out/bin/grep -E \"\$@\"" >> $out/bin/egrep
-      echo "#! /bin/sh" > $out/bin/fgrep
+      echo "#! ${stdenv.shell}" > $out/bin/fgrep
       echo "exec $out/bin/grep -F \"\$@\"" >> $out/bin/fgrep
       chmod +x $out/bin/egrep $out/bin/fgrep
     '';
