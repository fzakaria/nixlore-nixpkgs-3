From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] skim: better shebang
Date: Sun, 07 Jan 2018 10:55:48 +0000
Message-ID: <33561.patch.a7755efeb873@nixpkgs.nixlore.dev>
In-Reply-To: <33561@nixpkgs.nixlore.dev>
References: <33561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33561/commits/a7755efeb8738a0b0df3fd0702976cf5255d420c
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/skim/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/skim/default.nix b/pkgs/tools/misc/skim/default.nix
index acf1adc32014..709cbbe07912 100644
--- a/pkgs/tools/misc/skim/default.nix
+++ b/pkgs/tools/misc/skim/default.nix
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage rec {
     install -D -m 444 plugin/skim.vim -t $vim/plugin
 
     cat <<SCRIPT > $out/bin/sk-share
-    #!/bin/sh
+    #! ${stdenv.shell}
     # Run this script to find the skim shared folder where all the shell
     # integration scripts are living.
     echo $out/share/skim
