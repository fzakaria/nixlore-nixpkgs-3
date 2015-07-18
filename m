From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/75] Use stdenv.shell instead of /bin/sh
Date: Sat, 18 Jul 2015 16:55:20 +0000
Message-ID: <8881.patch.d852bb6eb301@nixpkgs.nixlore.dev>
In-Reply-To: <8881@nixpkgs.nixlore.dev>
References: <8881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8881/commits/d852bb6eb301a479b7cad590fe093a48492579f1
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/handbrake/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
index be10cc7744a5..8174f176386d 100644
--- a/pkgs/applications/video/handbrake/default.nix
+++ b/pkgs/applications/video/handbrake/default.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
   preConfigure = ''
     # Fake wget to prevent downloads
     mkdir wget
-    echo "#!/bin/sh" > wget/wget
+    echo "#! ${stdenv.shell}" > wget/wget
     echo "echo ===== Not fetching \$*" >> wget/wget
     echo "exit 1" >> wget/wget
     chmod +x wget/wget
