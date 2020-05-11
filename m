From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmsu: use $out instead of $bin
Date: Mon, 11 May 2020 00:48:24 +0000
Message-ID: <87564.patch.c14ca4250808@nixpkgs.nixlore.dev>
In-Reply-To: <87564@nixpkgs.nixlore.dev>
References: <87564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87564/commits/c14ca4250808203a7a9269c44a1e2fe06de5bafe
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/tmsu/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/filesystems/tmsu/default.nix b/pkgs/tools/filesystems/tmsu/default.nix
index d8533a4e7778..5efa218ed081 100644
--- a/pkgs/tools/filesystems/tmsu/default.nix
+++ b/pkgs/tools/filesystems/tmsu/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildGoPackage, fetchgit, fetchFromGitHub, go, fuse, installShellFiles }:
+{ stdenv, buildGoPackage, fetchFromGitHub, fuse, installShellFiles }:
 
 buildGoPackage rec {
   pname = "tmsu";
@@ -24,8 +24,8 @@ buildGoPackage rec {
   '';
 
   postInstall = ''
-    mv $bin/bin/{TMSU,tmsu}
-    cp src/misc/bin/* $bin/bin/
+    mv $out/bin/{TMSU,tmsu}
+    cp src/misc/bin/* $out/bin/
     installManPage src/misc/man/tmsu.1
     installShellCompletion --zsh src/misc/zsh/_tmsu
   '';
