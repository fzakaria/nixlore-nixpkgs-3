From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Cleanup
Date: Sun, 10 Mar 2019 22:19:54 +0000
Message-ID: <57306.patch.e08c2dbf2bca@nixpkgs.nixlore.dev>
In-Reply-To: <57306@nixpkgs.nixlore.dev>
References: <57306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57306/commits/e08c2dbf2bca0d8eeb33893e1877d7303ed630ca
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove unneeded call to patchShebangs
- Add a comment explaining the darwin libtoolize workaround
---
 pkgs/tools/networking/nfdump/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/nfdump/default.nix b/pkgs/tools/networking/nfdump/default.nix
index 774240d9f0ce..5ad3adfc9153 100644
--- a/pkgs/tools/networking/nfdump/default.nix
+++ b/pkgs/tools/networking/nfdump/default.nix
@@ -18,7 +18,8 @@ stdenv.mkDerivation {
   buildInputs = [ bzip2 libpcap ];
 
   preConfigure = ''
-    patchShebangs autogen.sh
+    # The script defaults to glibtoolize on darwin, so we pass the correct
+    # name explicitly.
     LIBTOOLIZE=libtoolize ./autogen.sh
   '';
 
