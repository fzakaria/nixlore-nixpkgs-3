From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/75] Use stdenv.shell instead of /bin/sh
Date: Sat, 18 Jul 2015 16:55:22 +0000
Message-ID: <8881.patch.77fe86b599af@nixpkgs.nixlore.dev>
In-Reply-To: <8881@nixpkgs.nixlore.dev>
References: <8881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8881/commits/77fe86b599afce9c8054732ee08ba995ee335c3b
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/xen/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/xen/generic.nix b/pkgs/applications/virtualization/xen/generic.nix
index 2c92a9834740..673788928b4e 100644
--- a/pkgs/applications/virtualization/xen/generic.nix
+++ b/pkgs/applications/virtualization/xen/generic.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation {
   preConfigure = ''
     # Fake wget: copy prefetched downloads instead
     mkdir wget
-    echo "#!/bin/sh" > wget/wget
+    echo "#! ${stdenv.shell}" > wget/wget
     echo "echo ===== Not fetching \$*, copy pre-fetched file instead" >> wget/wget
     echo "cp \$4 \$3" >> wget/wget
     chmod +x wget/wget
