From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openxpki: fix build
Date: Mon, 18 Apr 2016 20:23:14 +0000
Message-ID: <14806.patch.6df0c74cbdd2@nixpkgs.nixlore.dev>
In-Reply-To: <14806@nixpkgs.nixlore.dev>
References: <14806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14806/commits/6df0c74cbdd2a3336f58bb2470e7529edfddcf2a
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The openxpki build is not liking the multiple outputs of openssl. This
commit fixes the build, unfortunately not in the prettiest of ways.
---
 pkgs/servers/openxpki/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/openxpki/default.nix b/pkgs/servers/openxpki/default.nix
index dd1ed7c473b7..12ed3f56d9f4 100644
--- a/pkgs/servers/openxpki/default.nix
+++ b/pkgs/servers/openxpki/default.nix
@@ -50,7 +50,10 @@ buildPerlPackage {
       lib libapreq2 libnet podlators threads threadsshared version ];
 
   preConfigure = ''
-    export OPENSSL_PREFIX=${openssl}
+    substituteInPlace core/server/Makefile.PL \
+      --replace "my \$openssl_inc_dir = ''';" "my \$openssl_inc_dir = '${openssl}/include';" \
+      --replace "my \$openssl_lib_dir = ''';" "my \$openssl_lib_dir = '${openssl.out}/lib';" \
+      --replace "my \$openssl_binary  = ''';" "my \$openssl_binary  = '${openssl.bin}/bin/openssl';"
     substituteInPlace tools/vergen --replace "#!/usr/bin/perl" "#!${perl}/bin/perl"
     cp ${./vergen_revision_state} .vergen_revision_state
     cd core/server
