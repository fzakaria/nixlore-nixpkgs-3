From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/40] Remove build artifacts from e2fsprogs output.
Date: Tue, 15 Apr 2014 14:02:46 +0000
Message-ID: <2281.patch.3157dbe3ac4d@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281/commits/3157dbe3ac4de70873529c294e4d5c13cc906a95
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/e2fsprogs/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/filesystems/e2fsprogs/default.nix b/pkgs/tools/filesystems/e2fsprogs/default.nix
index dcbf7235e49c..f637bd3070a2 100644
--- a/pkgs/tools/filesystems/e2fsprogs/default.nix
+++ b/pkgs/tools/filesystems/e2fsprogs/default.nix
@@ -25,6 +25,12 @@ stdenv.mkDerivation rec {
 
   postInstall = "make install-libs";
 
+  # Remove references to the build directory
+  preFixup = ''
+    sed -i -e 's/ET_DIR=".*"/""/' $out/bin/compile_et
+    sed -i -e 's/SS_DIR=".*"/""/' $out/bin/mk_cmds
+  '';
+
   meta = {
     homepage = http://e2fsprogs.sourceforge.net/;
     description = "Tools for creating and checking ext2/ext3/ext4 filesystems";
