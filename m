From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] fix the java.library.path
Date: Fri, 13 Jul 2018 23:18:19 +0000
Message-ID: <43502.patch.b24e4e64938e@nixpkgs.nixlore.dev>
In-Reply-To: <43502@nixpkgs.nixlore.dev>
References: <43502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43502/commits/b24e4e64938e6bc5413405e751905f4260a1f803
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/charles/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
index 8cac15e78cba..75f617c32f28 100644
--- a/pkgs/applications/networking/charles/default.nix
+++ b/pkgs/applications/networking/charles/default.nix
@@ -25,7 +25,7 @@ in stdenv.mkDerivation rec {
 
   installPhase = ''
     makeWrapper ${jre}/bin/java $out/bin/charles \
-      --add-flags "-Xmx1024M -Dcharles.config="~/.charles.config" -Djava.library.path="$out/lib" -jar $out/share/java/charles.jar"
+      --add-flags "-Xmx1024M -Dcharles.config="~/.charles.config" -Djava.library.path="$out/share/java" -jar $out/share/java/charles.jar"
 
     for fn in lib/*.jar; do
       install -D -m644 $fn $out/share/java/$(basename $fn)
