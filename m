From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/75] Use stdenv.shell instead of /bin/sh
Date: Sat, 18 Jul 2015 16:54:32 +0000
Message-ID: <8881.patch.eda9e5d2d555@nixpkgs.nixlore.dev>
In-Reply-To: <8881@nixpkgs.nixlore.dev>
References: <8881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8881/commits/eda9e5d2d555ebfe84d6c3feb0a8c4f86c59af2d
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/freestyle/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/freestyle/default.nix b/pkgs/misc/freestyle/default.nix
index bb3520e300ab..79ae79daa66b 100644
--- a/pkgs/misc/freestyle/default.nix
+++ b/pkgs/misc/freestyle/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
     cp build/Freestyle $hide
     cp -r build/linux-g++/debug/lib/python $hide/pylib
     cat > $out/bin/Freestyle << EOF
-      #!/bin/sh
+      #! ${stdenv.shell}
       echo use export PYTHONPATH to add your py files to the search path
       echo the style modules can be loded from directory $moddir
       echo starting Freestyle know - have fun
