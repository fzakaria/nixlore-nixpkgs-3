From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] virtualbox: Don't build modules for guests.
Date: Fri, 17 Aug 2012 11:07:19 +0000
Message-ID: <109.patch.1b8ec2eeec02@nixpkgs.nixlore.dev>
In-Reply-To: <109@nixpkgs.nixlore.dev>
References: <109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109/commits/1b8ec2eeec021ad6a60bb0644cb93c0bcaad1142
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're the host so we don't need the kernel modules for the guest additions, as
they're build with in a separate derivation anyway.
---
 pkgs/applications/virtualization/virtualbox/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index e28d38936524..70d4bc072763 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -11,8 +11,7 @@ with stdenv.lib;
 let
   version = "4.1.18";
   forEachModule = action: ''
-    for makefile in $sourcedir/out/linux.*/release/bin/src/*/Makefile \
-                    $sourcedir/out/linux.*/release/bin/additions/src/*/Makefile
+    for makefile in $sourcedir/out/linux.*/release/bin/src/*/Makefile
     do
       mod="$(dirname "$makefile")"
       export INSTALL_MOD_PATH="$out"
