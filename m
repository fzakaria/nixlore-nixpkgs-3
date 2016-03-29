From: "Nathan Zadoks" <nathan@nathan7.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] fish: don't use manpath(1) from PATH in functions/man.fish
Date: Tue, 29 Mar 2016 14:53:05 +0000
Message-ID: <14301.patch.e83aed4c10b0@nixpkgs.nixlore.dev>
In-Reply-To: <14301@nixpkgs.nixlore.dev>
References: <14301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14301/commits/e83aed4c10b05339329f4ca13414c59036563d0e
X-GitHub-Login: Balletie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Close #12762.

(cherry picked from commit 1072e2bf4df3b34fc50d75c0a1d76bd1fecb180b)
---
 pkgs/shells/fish/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
index 60984de23989..2b8235dddc63 100644
--- a/pkgs/shells/fish/default.nix
+++ b/pkgs/shells/fish/default.nix
@@ -30,6 +30,7 @@ stdenv.mkDerivation rec {
       --replace "clear;" "${ncurses}/bin/clear;"
   '' + stdenv.lib.optionalString (!stdenv.isDarwin) ''
     sed -i "s|Popen(\['manpath'|Popen(\['${man_db}/bin/manpath'|" "$out/share/fish/tools/create_manpage_completions.py"
+    sed -i "s|command manpath|command ${man_db}/bin/manpath|" "$out/share/fish/functions/man.fish"
   '' + ''
     sed -i "s|/sbin /usr/sbin||" \
            "$out/share/fish/functions/__fish_complete_subcommand_root.fish"
