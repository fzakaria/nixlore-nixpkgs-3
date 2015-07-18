From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/75] Use stdenv.shell instead of /bin/sh
Date: Sat, 18 Jul 2015 16:54:54 +0000
Message-ID: <8881.patch.6aaae8bd08d1@nixpkgs.nixlore.dev>
In-Reply-To: <8881@nixpkgs.nixlore.dev>
References: <8881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8881/commits/6aaae8bd08d10e938710c66f290a8d4d785180a9
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/adobe-flex-sdk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/adobe-flex-sdk/default.nix b/pkgs/development/compilers/adobe-flex-sdk/default.nix
index 69557019f15d..d0ad8bf486f9 100644
--- a/pkgs/development/compilers/adobe-flex-sdk/default.nix
+++ b/pkgs/development/compilers/adobe-flex-sdk/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     for i in $t/bin/*; do
       b="$(basename "$i")";
     cat > "$out/bin/$b" << EOF
-    #!/bin/sh
+    #! ${stdenv.shell}
     exec $t/bin/$b "\$@"
     EOF
       chmod +x $out/bin/$b $t/bin/$b
