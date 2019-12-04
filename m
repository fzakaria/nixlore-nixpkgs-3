From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nnn: use installShellCompletion
Date: Wed, 04 Dec 2019 10:51:23 +0000
Message-ID: <74971.patch.43027334f6cb@nixpkgs.nixlore.dev>
In-Reply-To: <74971@nixpkgs.nixlore.dev>
References: <74971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74971/commits/43027334f6cb783590dbcd4139ac67cf9aff8398
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/nnn/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/nnn/default.nix b/pkgs/applications/misc/nnn/default.nix
index 525350f55ab4..9cd174538388 100644
--- a/pkgs/applications/misc/nnn/default.nix
+++ b/pkgs/applications/misc/nnn/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, pkgconfig, ncurses, readline, conf ? null }:
+{ stdenv, fetchFromGitHub, installShellFiles, pkgconfig, ncurses, readline, conf ? null }:
 
 with stdenv.lib;
 
@@ -16,16 +16,16 @@ stdenv.mkDerivation rec {
   configFile = optionalString (conf != null) (builtins.toFile "nnn.h" conf);
   preBuild = optionalString (conf != null) "cp ${configFile} nnn.h";
 
-  nativeBuildInputs = [ pkgconfig ];
+  nativeBuildInputs = [ installShellFiles pkgconfig ];
   buildInputs = [ readline ncurses ];
 
   makeFlags = [ "DESTDIR=${placeholder "out"}" "PREFIX=" ];
 
   # shell completions
   postInstall = ''
-    install -Dm555 misc/auto-completion/bash/nnn-completion.bash $out/share/bash-completion/completions/nnn.bash
-    install -Dm555 misc/auto-completion/zsh/_nnn -t $out/share/zsh/site-functions
-    install -Dm555 misc/auto-completion/fish/nnn.fish -t $out/share/fish/vendor_completions.d
+    installShellCompletion misc/auto-completion/bash/nnn-completion.bash
+    installShellCompletion misc/auto-completion/zsh/_nnn
+    installShellCompletion misc/auto-completion/fish/nnn.fish
   '';
 
   meta = {
