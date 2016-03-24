From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive-new: fix updmap in combine function
Date: Thu, 24 Mar 2016 20:25:20 +0000
Message-ID: <14183.patch.fe73e7f7a08c@nixpkgs.nixlore.dev>
In-Reply-To: <14183@nixpkgs.nixlore.dev>
References: <14183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14183/commits/fe73e7f7a08c26f4db66953899db02ec7cd90556
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive-new/combine.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive-new/combine.nix b/pkgs/tools/typesetting/tex/texlive-new/combine.nix
index e69c6ec425c3..326521b32cc1 100644
--- a/pkgs/tools/typesetting/tex/texlive-new/combine.nix
+++ b/pkgs/tools/typesetting/tex/texlive-new/combine.nix
@@ -76,7 +76,7 @@ in buildEnv {
       rm ./texmf.cnf
       cat "$cnfOrig" | sed 's/texmf-dist/texmf/g' > ./texmf.cnf
 
-      rm updmap.cfg
+      #rm updmap.cfg
     )
   '' +
     # updmap.cfg seems like not needing changes
@@ -158,7 +158,8 @@ in buildEnv {
     texlinks.sh "$out/bin" && wrapBin
     perl `type -P fmtutil.pl` --sys --refresh | grep '^fmtutil' # too verbose
     #texlinks.sh "$out/bin" && wrapBin # do we need to regenerate format links?
-    perl `type -P updmap.pl` --sys --syncwithtrees --force
+    echo "y" | perl `type -P updmap.pl` --sys --syncwithtrees --force
+    perl `type -P updmap.pl` --sys --force
     perl `type -P mktexlsr.pl` ./share/texmf-* # to make sure
   '' +
     # install (wrappers for) scripts, based on a list from upstream texlive
