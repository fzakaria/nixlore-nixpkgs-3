From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] exult: use FluidR3_GM.sf2
Date: Thu, 24 Dec 2026 03:00:55 +0000
Message-ID: <606757.patch.b24cb2476891@nixpkgs.nixlore.dev>
In-Reply-To: <606757@nixpkgs.nixlore.dev>
References: <606757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606757/commits/b24cb2476891e947cf719e82b5bf5c9ea70c385a
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exult/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/exult/package.nix b/pkgs/by-name/ex/exult/package.nix
index e23cb41e427b..2592f12b6c15 100644
--- a/pkgs/by-name/ex/exult/package.nix
+++ b/pkgs/by-name/ex/exult/package.nix
@@ -123,7 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postInstall = ''
-    ln -s ${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2 $out/share/exult/default.sf2
+    ln -s ${soundfont-fluid}/share/soundfonts/FluidR3_GM.sf2 $out/share/exult/default.sf2
     cat > $out/share/exult/timidity.cfg <<EOF
     dir ${freepats}
     source ${freepats}/freepats.cfg
