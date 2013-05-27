From: "Gergely Risko" <gergely@risko.hu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix vboot_reference's libuuid overriding to work on systems wo libuuid
Date: Mon, 27 May 2013 21:38:06 +0000
Message-ID: <569.patch.29b6370b0c46@nixpkgs.nixlore.dev>
In-Reply-To: <569@nixpkgs.nixlore.dev>
References: <569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569/commits/29b6370b0c4678ea8ae8413001d9a2911594886e
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/vboot_reference/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/system/vboot_reference/default.nix b/pkgs/tools/system/vboot_reference/default.nix
index 257a4ec4fd0b..4c3c58b35cdd 100644
--- a/pkgs/tools/system/vboot_reference/default.nix
+++ b/pkgs/tools/system/vboot_reference/default.nix
@@ -16,9 +16,11 @@ in stdenv.mkDerivation {
     sha256 = "00qhwhh5ygrcfm9is8hrk1spqdvfs6aa744h10jbr03zics5bvac";
   };
 
-  buildInputs = [ pkgconfig openssl
-                  (stdenv.lib.overrideDerivation libuuid
-                    (args: { configureFlags = args.configureFlags + " --enable-static"; })) ];
+  buildInputs = [ pkgconfig openssl ] ++
+                (if libuuid == null
+                 then []
+                 else [ (stdenv.lib.overrideDerivation libuuid
+                          (args: { configureFlags = args.configureFlags + " --enable-static"; })) ]);
 
   buildPhase = ''
     make ARCH=${arch} `pwd`/build/cgpt/cgpt
