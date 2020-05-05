From: "Roman Volosatovs" <rvolosatovs@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopass: adapt to buildGoModule output naming scheme
Date: Tue, 05 May 2020 19:17:32 +0000
Message-ID: <86977.patch.93dd4b51185f@nixpkgs.nixlore.dev>
In-Reply-To: <86977@nixpkgs.nixlore.dev>
References: <86977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86977/commits/93dd4b51185f7e5609aa2225ee51123eb9072853
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gopass/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/gopass/default.nix b/pkgs/tools/security/gopass/default.nix
index 8d7cb5810d9f..59a5e800aedb 100644
--- a/pkgs/tools/security/gopass/default.nix
+++ b/pkgs/tools/security/gopass/default.nix
@@ -36,7 +36,7 @@ buildGoModule rec {
       installShellCompletion gopass.$shell
     done
   '' + stdenv.lib.optionalString passAlias ''
-    ln -s $bin/bin/gopass $bin/bin/pass
+    ln -s $out/bin/gopass $out/bin/pass
   '';
 
   postFixup = ''
