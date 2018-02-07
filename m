From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] theharvester: no need to copy main script
Date: Wed, 07 Feb 2018 17:30:04 +0000
Message-ID: <34704.patch.df611eebe92b@nixpkgs.nixlore.dev>
In-Reply-To: <34704@nixpkgs.nixlore.dev>
References: <34704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34704/commits/df611eebe92b186ebf668ead35ab8f8704fb8a9d
X-GitHub-Login: treemo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/theharvester/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/theharvester/default.nix b/pkgs/tools/security/theharvester/default.nix
index 6a340bdacd0f..f1bac7adba10 100644
--- a/pkgs/tools/security/theharvester/default.nix
+++ b/pkgs/tools/security/theharvester/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
 
     # make project runnable
     chmod +x $out/share/${pname}/theHarvester.py
-    cp -a $out/share/${pname}/theHarvester.py $out/bin
+    ln -s $out/share/${pname}/theHarvester.py $out/bin
 
     wrapProgram "$out/bin/theHarvester.py" --prefix PYTHONPATH : $out/share/${pname}:$PYTHONPATH
   '';
