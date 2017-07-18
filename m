From: "Svend Sorensen" <svend@ciffer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminal-notifier: add shebang line to wrapper
Date: Tue, 18 Jul 2017 19:28:46 +0000
Message-ID: <27476.patch.50df14d16368@nixpkgs.nixlore.dev>
In-Reply-To: <27476@nixpkgs.nixlore.dev>
References: <27476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27476/commits/50df14d16368f4a21e6ee2bc15c3e0620e016d86
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add shebang line to terminal-notifier to wrapper script. Without this line, the
script fails with "Exec format error" when called outside a shell (e.g. from
the Emacs alert package).
---
 pkgs/applications/misc/terminal-notifier/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/terminal-notifier/default.nix b/pkgs/applications/misc/terminal-notifier/default.nix
index d9046c55e12a..47cea34d4a54 100644
--- a/pkgs/applications/misc/terminal-notifier/default.nix
+++ b/pkgs/applications/misc/terminal-notifier/default.nix
@@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin
     cp -r terminal-notifier.app $out/Applications
     cat >$out/bin/terminal-notifier <<EOF
+    #!${stdenv.shell}
     cd $out/Applications/terminal-notifier.app
     exec ./Contents/MacOS/terminal-notifier "\$@"
     EOF
