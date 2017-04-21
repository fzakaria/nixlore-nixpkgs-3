From: "Alexey Lebedeff" <alebedev@mirantis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf: Expose interactive shell scripts
Date: Fri, 21 Apr 2017 09:35:23 +0000
Message-ID: <25080.patch.849b3a30e48a@nixpkgs.nixlore.dev>
In-Reply-To: <25080@nixpkgs.nixlore.dev>
References: <25080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25080/commits/849b3a30e48a8ae3a2a53c0264d3ec5d921237cc
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that while those scripts have 'completion' in their name, they
are not a completion scripts that should be added to
'bash-completion.d' and friends.

Explicitly listing `outputsToInstall` is necessary so we can have all
the goodise (vim-plugin, shell scripts) in our `~/.nix-profile` when
using `nix-env`. See
https://github.com/NixOS/nixpkgs/issues/24717#issuecomment-294351473
---
 pkgs/tools/misc/fzf/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/misc/fzf/default.nix b/pkgs/tools/misc/fzf/default.nix
index 6001a785c7a3..02fa93e654cf 100644
--- a/pkgs/tools/misc/fzf/default.nix
+++ b/pkgs/tools/misc/fzf/default.nix
@@ -31,6 +31,12 @@ buildGoPackage rec {
     cp -r $src/man/man1 $man/share/man
     mkdir -p $out/share/vim-plugins
     ln -s $out/share/go/src/github.com/junegunn/fzf $out/share/vim-plugins/${name}
+
+    # Make scripts readily available for sourcing from shells. Note
+    # that while files there have 'completion' in their name, they are
+    # not a completions scripts (so no copying to bash-completion.d and friends).
+    mkdir -p $out/share/fzf
+    (cd $out/share/fzf && cp -s $out/share/go/src/github.com/junegunn/fzf/shell/* .)
   '';
 
   meta = with stdenv.lib; {
@@ -38,5 +44,6 @@ buildGoPackage rec {
     description = "A command-line fuzzy finder written in Go";
     license = licenses.mit;
     platforms = platforms.unix;
+    outputsToInstall = [ "out" "bin" "man" ];
   };
 }
