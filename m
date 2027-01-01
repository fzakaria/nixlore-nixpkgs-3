From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] likwid: fix feedGnuplot not finding gnuplot
Date: Fri, 01 Jan 2027 20:15:21 +0000
Message-ID: <610266.patch.9c9a355a19ef@nixpkgs.nixlore.dev>
In-Reply-To: <610266@nixpkgs.nixlore.dev>
References: <610266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610266/commits/9c9a355a19effca890f4b200c65704f8b028eabd
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ia28f3b6872ef79819b0b87f3ae437b836a6a6964
---
 pkgs/by-name/li/likwid/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/likwid/package.nix b/pkgs/by-name/li/likwid/package.nix
index bcf086b92d08..7d98ef64b556 100644
--- a/pkgs/by-name/li/likwid/package.nix
+++ b/pkgs/by-name/li/likwid/package.nix
@@ -6,6 +6,7 @@
   replaceVars,
   coreutils,
   gnugrep,
+  gnuplot,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -29,7 +30,13 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  postPatch = "patchShebangs bench/ perl/";
+  postPatch = ''
+    patchShebangs bench/ perl/
+
+    substituteInPlace perl/feedGnuplot \
+      --replace-fail "'gnuplot --version |'" "'${lib.getExe gnuplot} --version |'" \
+      --replace-fail '"|gnuplot ' '"|${lib.getExe gnuplot} '
+  '';
 
   makeFlags = [ "PREFIX=$(out)" ];
 
