From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: install completions
Date: Sun, 02 Feb 2020 19:05:17 +0000
Message-ID: <79062.r351960516@nixpkgs.nixlore.dev>
In-Reply-To: <79062@nixpkgs.nixlore.dev>
References: <79062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79062#pullrequestreview-351960516
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Executing `$bin/bin/rclone` in `postInstall` would break cross compilation. Consider these changes:
I've tested these changes by building `rclone` and also `pkgsCross.aarch64-multiplatform.rclone`

```patch
--- a/pkgs/applications/networking/sync/rclone/default.nix
+++ b/pkgs/applications/networking/sync/rclone/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoPackage, fetchFromGitHub, buildPackages }:
 
 buildGoPackage rec {
   pname = "rclone";
@@ -17,11 +17,15 @@ buildGoPackage rec {
 
   outputs = [ "bin" "out" "man" ];
 
-  postInstall = ''
+  postInstall = let
+    rcloneBin = if (stdenv.buildPlatform == stdenv.hostPlatform)
+                then "$bin"
+                else (stdenv.lib.getBin buildPackages.rclone);
+  in ''
     install -D -m644 $src/rclone.1 $man/share/man/man1/rclone.1
     mkdir -p $bin/share/zsh/site-functions $bin/share/bash-completion/completions/
-    $bin/bin/rclone genautocomplete zsh $bin/share/zsh/site-functions/_rclone
-    $bin/bin/rclone genautocomplete bash $bin/share/bash-completion/completions/rclone.bash
+    ${rcloneBin}/bin/rclone genautocomplete zsh $bin/share/zsh/site-functions/_rclone
+    ${rcloneBin}/bin/rclone genautocomplete bash $bin/share/bash-completion/completions/rclone.bash
   '';
 
   meta = with stdenv.lib; {
```

Other than that, LGTM
