From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-ignore: split outputs
Date: Fri, 19 Apr 2019 14:37:21 +0000
Message-ID: <59889.patch.dd5ac26e785b@nixpkgs.nixlore.dev>
In-Reply-To: <59889@nixpkgs.nixlore.dev>
References: <59889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59889/commits/dd5ac26e785bb2ce1fc9ad60d64c4eb9d738f0dd
X-GitHub-Login: sondr3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use a separate `man` output[1]. All outputs will be installed when using
the package i.e. with `nix-env -f . -iA gitAndTools.git-ignore`.

[1] https://nixos.org/nix/manual/#ssec-derivation
---
 .../version-management/git-and-tools/git-ignore/default.nix  | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git-ignore/default.nix b/pkgs/applications/version-management/git-and-tools/git-ignore/default.nix
index 7d5b779e34ed..df1f007faa75 100644
--- a/pkgs/applications/version-management/git-and-tools/git-ignore/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-ignore/default.nix
@@ -21,9 +21,10 @@ buildRustPackage rec {
     darwin.apple_sdk.frameworks.Security
   ];
 
+  outputs = [ "out" "man" ];
   preFixup = ''
-    mkdir -p "$out/man/man1"
-    cp target/release/build/git-ignore-*/out/git-ignore.1 "$out/man/man1/"
+    mkdir -p "$man/man/man1"
+    cp target/release/build/git-ignore-*/out/git-ignore.1 "$man/man/man1/"
   '';
 
   meta = with stdenv.lib; {
