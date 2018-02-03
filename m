From: "Jakub Skokan" <jakub.skokan@havefun.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bundler app: add support for man pages
Date: Sat, 03 Feb 2018 06:50:34 +0000
Message-ID: <34548.patch.0b6155dc74ad@nixpkgs.nixlore.dev>
In-Reply-To: <34548@nixpkgs.nixlore.dev>
References: <34548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34548/commits/0b6155dc74ad374123dbda9e3b77ef71227946c0
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expected gem directory structure is man/manN/name.N where N is man section,
e.g. man/man1/ls.1. Then set bundlerApp.manpages = [ "man1/ls.1" ].
---
 pkgs/development/ruby-modules/bundler-app/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/ruby-modules/bundler-app/default.nix b/pkgs/development/ruby-modules/bundler-app/default.nix
index c8f61389ad3f..71db10d9da37 100644
--- a/pkgs/development/ruby-modules/bundler-app/default.nix
+++ b/pkgs/development/ruby-modules/bundler-app/default.nix
@@ -16,6 +16,9 @@
 , gemdir
   # Exes is the list of executables provided by the gems in the Gemfile
 , exes ? []
+  # List of manpages in "dir/name.N" format where N is a man section.
+  # If package provides man/ls.1. Then set bundlerApp.manpages = [ "man/ls.1" ].
+, manpages ? []
   # Scripts are ruby programs depend on gems in the Gemfile (e.g. scripts/rails)
 , scripts ? []
 , ruby ? defs.ruby
@@ -38,6 +41,9 @@ in
    runCommand basicEnv.name cmdArgs ''
     mkdir -p $out/bin;
       ${(lib.concatMapStrings (x: "ln -s '${basicEnv}/bin/${x}' $out/bin/${x};\n") exes)}
+      ${(lib.concatMapStrings (x: "manSection=$(basename ${x} | grep -o '[0-9]\$');\n" +
+              "mkdir -p $out/share/man/man$manSection;\n" +
+              "ln -s '${basicEnv}/${ruby.gemPath}/gems/${basicEnv.name}/${x}' $out/share/man/man$manSection/;\n") manpages)}
       ${(lib.concatMapStrings (s: "makeWrapper $out/bin/$(basename ${s}) $srcdir/${s} " +
               "--set BUNDLE_GEMFILE ${basicEnv.confFiles}/Gemfile "+
               "--set BUNDLE_PATH ${basicEnv}/${ruby.gemPath} "+
