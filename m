From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffsend: 0.2.36 -> 0.2.37
Date: Tue, 19 Mar 2019 06:53:58 +0000
Message-ID: <57894.patch.e7abeb41cd7a@nixpkgs.nixlore.dev>
In-Reply-To: <57894@nixpkgs.nixlore.dev>
References: <57894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57894/commits/e7abeb41cd7a9b19b40c532ba342d1dbca5e2282
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/timvisee/ffsend/releases/tag/v0.2.37
---
 pkgs/tools/misc/ffsend/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/ffsend/default.nix b/pkgs/tools/misc/ffsend/default.nix
index dba608f41af9..2d661300b4de 100644
--- a/pkgs/tools/misc/ffsend/default.nix
+++ b/pkgs/tools/misc/ffsend/default.nix
@@ -5,17 +5,17 @@
 with rustPlatform;
 
 buildRustPackage rec {
-  name = "ffsend-${version}";
-  version = "0.2.36";
+  pname = "ffsend";
+  version = "0.2.37";
 
   src = fetchFromGitLab {
     owner = "timvisee";
-    repo = "ffsend";
+    repo = pname;
     rev = "v${version}";
-    sha256 = "0k2sl1f5isxj8qajmhf36xh6k9j9qq7nkqm27wfm3gvc6b4flk0r";
+    sha256 = "1c2iihd9abri6019qyl78n7l86pbh7ahy7hp2ijdzhrlsjdanzcr";
   };
 
-  cargoSha256 = "1l4060kawba56gxsngba2yjshhaygrs17k1msjbj38vrg07zrnbp";
+  cargoSha256 = "04gcsjjn3fnc5q0z6jbyd439x4hylyfl912245wmpjchm0k2k22b";
 
   # Note: On Linux, the clipboard feature requires `xclip` to be in the `PATH`. Ideally we'd
   # depend on `xclip` and patch the source to run `xclip` from the Nix store instead of from `PATH`.
@@ -30,8 +30,9 @@ buildRustPackage rec {
   ;
 
   postInstall = ''
-    mkdir -p $out/share/zsh/site-functions
-    cp contrib/completions/zsh/_ffsend $out/share/zsh/site-functions/_ffsend
+    install -DTm755 {contrib/completions,$out/share/zsh/site-functions}/_ffsend
+    install -DTm755 {contrib/completions,$out/share/bash-completion/completions}/ffsend.bash
+    install -DTm755 {contrib/completions,$out/etc/fish/completions}/ffsend.fish
   '';
 
   meta = with stdenv.lib; {
