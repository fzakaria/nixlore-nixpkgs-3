From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] git: split into bin and out outputs
Date: Sat, 10 Oct 2026 20:49:57 +0000
Message-ID: <572595.patch.1fe018cabc72@nixpkgs.nixlore.dev>
In-Reply-To: <572595@nixpkgs.nixlore.dev>
References: <572595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572595/commits/1fe018cabc724c652b3a0e5aab99b221eb29a771
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bin output is git without its perl and python commands. The out
output has those commands, gitweb, Git.pm and contrib, and links to
everything in bin, so it is the whole of git.

bin is the first output, so "${git}", lib.getBin and lib.getExe give the
small git. Build inputs and installs give out: lib.getDev falls back to
it, and meta.outputsToInstall names it. A package that refers to ${git}
at run time now has a closure of 151.4 MiB instead of 388.7 MiB on
x86_64-linux.

The perl and python commands come from SCRIPT_PERL and SCRIPT_PYTHON in
the upstream Makefile, so new upstream commands need no change here. git
finds them through $PATH, because its exec path is in bin. An output
check keeps perl and python out of the closure of bin.

The sample hooks now call perl from $PATH. Packages that need the perl
commands through "${git}" now use git.out: gitweb, diff-so-fancy,
svn2git and weblate.

Assisted-by: Claude Code (claude-opus-5)
---
 nixos/modules/services/web-apps/weblate.nix |  2 +-
 pkgs/by-name/di/diff-so-fancy/package.nix   |  2 +-
 pkgs/by-name/gi/git/package.nix             | 84 ++++++++++++++-------
 pkgs/by-name/gi/gitweb/package.nix          |  2 +-
 pkgs/by-name/sv/svn2git/package.nix         |  2 +-
 pkgs/by-name/we/weblate/package.nix         |  2 +-
 6 files changed, 63 insertions(+), 31 deletions(-)

diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
index 6836390ece81..ddde578d9bd5 100644
--- a/nixos/modules/services/web-apps/weblate.nix
+++ b/nixos/modules/services/web-apps/weblate.nix
@@ -143,7 +143,7 @@ let
 
   # Packages needed at runtime
   weblatePath = with pkgs; [
-    gitSVN
+    gitSVN.out
     subversion
     gettext
     fontconfig
diff --git a/pkgs/by-name/di/diff-so-fancy/package.nix b/pkgs/by-name/di/diff-so-fancy/package.nix
index 5114a154a21b..bbbe83919416 100644
--- a/pkgs/by-name/di/diff-so-fancy/package.nix
+++ b/pkgs/by-name/di/diff-so-fancy/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # ncurses is needed for `tput`
     wrapProgram $out/lib/diff-so-fancy/diff-so-fancy \
-      --prefix PATH : "${git}/share/git/contrib/diff-highlight" \
+      --prefix PATH : "${git.out}/share/git/contrib/diff-highlight" \
       --prefix PATH : "${git}/bin" \
       --prefix PATH : "${coreutils}/bin" \
       --prefix PATH : "${ncurses.out}/bin"
diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 4fbbde2d94fa..8eb998257976 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -117,7 +117,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-8LC/iSZLm9LhxkA2PnUpZDmJ2nYoFgBHPFB0XNNKYH8=";
   };
 
-  outputs = [ "out" ] ++ lib.optional withManual "doc";
+  # $bin is git without its perl and python commands; $out is all of git and
+  # links to $bin. bin comes first, so that "${git}" is the small one.
+  outputs = [
+    "bin"
+    "out"
+  ]
+  ++ lib.optional withManual "doc";
+  outputLib = "bin";
+  outputDoc = if withManual then "doc" else "bin";
   separateDebugInfo = true;
   __structuredAttrs = true;
 
@@ -242,7 +250,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   makeFlags = [
-    "prefix=\${out}"
+    "prefix=\${bin}"
     "ZLIB_NG=1"
   ]
   # Git does not allow setting a shell separately for building and run-time.
@@ -320,22 +328,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   preInstall =
     lib.optionalString osxkeychainSupport ''
-      mkdir -p $out/libexec/git-core
-      ln -s $out/share/git/contrib/credential/osxkeychain/git-credential-osxkeychain $out/libexec/git-core/
+      install -Dm755 -t $bin/libexec/git-core contrib/credential/osxkeychain/git-credential-osxkeychain
 
       # ideally unneeded, but added for backwards compatibility
-      mkdir -p $out/bin
-      ln -s $out/libexec/git-core/git-credential-osxkeychain $out/bin/
+      mkdir -p $bin/bin
+      ln -s $bin/libexec/git-core/git-credential-osxkeychain $bin/bin/
 
       rm -f $PWD/contrib/credential/osxkeychain/git-credential-osxkeychain.o
     ''
     + lib.optionalString withLibsecret ''
-      mkdir -p $out/libexec/git-core
-      ln -s $out/share/git/contrib/credential/libsecret/git-credential-libsecret $out/libexec/git-core/
+      install -Dm755 -t $bin/libexec/git-core contrib/credential/libsecret/git-credential-libsecret
 
       # ideally unneeded, but added for backwards compatibility
-      mkdir -p $out/bin
-      ln -s $out/libexec/git-core/git-credential-libsecret $out/bin/
+      mkdir -p $bin/bin
+      ln -s $bin/libexec/git-core/git-credential-libsecret $bin/bin/
 
       rm -f $PWD/contrib/credential/libsecret/git-credential-libsecret.o
     '';
@@ -354,11 +360,19 @@ stdenv.mkDerivation (finalAttrs: {
     make -C contrib/subtree "''${flagsArray[@]}" install ${lib.optionalString withManual "install-doc"}
     rm -rf contrib/subtree
 
+    # Everything that needs perl or python goes to $out.
+    for prog in $(sed -n 's/^SCRIPT_\(PERL\|PYTHON\) += \(.*\)\.\(perl\|py\)$/\2/p' Makefile) git-instaweb; do
+      moveToOutput libexec/git-core/$prog "$out"
+    done
+    rm $bin/bin/git-cvsserver
+    moveToOutput share/gitweb "$out"
+
     # Install contrib stuff.
-    mkdir -p $out/share/git
+    mkdir -p $bin/share/git/contrib $out/share/git
     cp -a contrib $out/share/git/
-    mkdir -p $out/share/bash-completion/completions
-    ln -s $out/share/git/contrib/completion/git-prompt.sh $out/share/bash-completion/completions/
+    mv $out/share/git/contrib/completion $bin/share/git/contrib/
+    mkdir -p $bin/share/bash-completion/completions
+    ln -s $bin/share/git/contrib/completion/git-prompt.sh $bin/share/bash-completion/completions/
 
     # Fix references to the perl, sed, awk and various coreutil binaries used by
     # shell scripts that git calls (e.g. filter-branch)
@@ -378,12 +392,12 @@ stdenv.mkDerivation (finalAttrs: {
     EOS
     )"
     perl -0777 -i -pe "$SCRIPT" \
-      $out/libexec/git-core/git-{sh-setup,filter-branch,merge-octopus,mergetool,quiltimport,request-pull,submodule,subtree,web--browse}
+      $bin/libexec/git-core/git-{sh-setup,filter-branch,merge-octopus,mergetool,quiltimport,request-pull,submodule,subtree,web--browse}
 
 
     # Also put git-http-backend into $PATH, so that we can use smart
     # HTTP(s) transports for pushing
-    ln -s $out/libexec/git-core/git-http-backend${stdenv.hostPlatform.extensions.executable} $out/bin/git-http-backend
+    ln -s $bin/libexec/git-core/git-http-backend${stdenv.hostPlatform.extensions.executable} $bin/bin/git-http-backend
   ''
   + lib.optionalString perlSupport ''
     makeWrapper $out/share/git/contrib/git-jump/git-jump $out/bin/git-jump \
@@ -392,8 +406,6 @@ stdenv.mkDerivation (finalAttrs: {
     # wrap perl commands
     makeWrapper "$out/share/git/contrib/credential/netrc/git-credential-netrc.perl" $out/libexec/git-core/git-credential-netrc \
                 --set PERL5LIB   "$out/${perlPackages.perl.libPrefix}:${perlPackages.makePerlPath perlLibs}"
-    # ideally unneeded, but added for backwards compatibility
-    ln -s $out/libexec/git-core/git-credential-netrc $out/bin/
 
     wrapProgram $out/libexec/git-core/git-cvsimport \
                 --set GITPERLLIB "$out/${perlPackages.perl.libPrefix}:${perlPackages.makePerlPath perlLibs}"
@@ -461,21 +473,21 @@ stdenv.mkDerivation (finalAttrs: {
         for prog in bin/gitk libexec/git-core/{git-gui,git-citool,git-gui--askpass}; do
           sed -i -e "s|exec 'wish'|exec '${tk}/bin/wish'|g" \
                  -e "s|exec wish|exec '${tk}/bin/wish'|g" \
-                 "$out/$prog"
+                 "$bin/$prog"
         done
-        ln -s $out/share/git/contrib/completion/git-completion.bash $out/share/bash-completion/completions/gitk
+        ln -s $bin/share/git/contrib/completion/git-completion.bash $bin/share/bash-completion/completions/gitk
       ''
     else
       ''
         for prog in bin/gitk libexec/git-core/git-gui; do
-          rm "$out/$prog"
+          rm "$bin/$prog"
         done
       ''
   )
   + lib.optionalString osxkeychainSupport ''
     # enable git-credential-osxkeychain on darwin if desired (default)
-    mkdir -p $out/etc
-    cat > $out/etc/gitconfig << EOF
+    mkdir -p $bin/etc
+    cat > $bin/etc/gitconfig << EOF
     [credential]
       helper = osxkeychain
     EOF
@@ -627,11 +639,31 @@ stdenv.mkDerivation (finalAttrs: {
     disable_test t7815-grep-binary
   '';
 
-  postFixup = lib.optionalString withManual ''
-    grep -rlF $doc $out | xargs remove-references-to -t $doc
-  '';
+  postFixup =
+    # sample hooks are inert until renamed, so they must not pull perl into $bin.
+    lib.optionalString perlSupport ''
+      hooks=$bin/share/git-core/templates/hooks
+      substituteInPlace $hooks/fsmonitor-watchman.sample \
+        --replace-fail "#!${perlPackages.perl}/bin/perl" "#!/usr/bin/env perl"
+      substituteInPlace $hooks/prepare-commit-msg.sample $hooks/pre-rebase.sample \
+        --replace-fail "${perlPackages.perl}/bin/perl" perl
+    ''
+    # git finds the commands of $out through $PATH, not through its exec path.
+    + ''
+      mkdir -p $out/bin
+      for prog in $out/libexec/git-core/*; do
+        ln -s ../libexec/git-core/''${prog##*/} $out/bin/
+      done
+      cp -rs $bin/* $out/
+    ''
+    + lib.optionalString withManual ''
+      grep -rlF $doc $bin | xargs remove-references-to -t $doc
+    '';
 
-  outputChecks.out.disallowedRequisites = lib.optional withManual "doc";
+  outputChecks.bin.disallowedRequisites =
+    lib.optional perlSupport perlPackages.perl
+    ++ lib.optional pythonSupport python3
+    ++ lib.optional withManual "doc";
 
   stripDebugList = [
     "lib"
diff --git a/pkgs/by-name/gi/gitweb/package.nix b/pkgs/by-name/gi/gitweb/package.nix
index 4a0e51f0d5d8..aea900a53d78 100644
--- a/pkgs/by-name/gi/gitweb/package.nix
+++ b/pkgs/by-name/gi/gitweb/package.nix
@@ -25,7 +25,7 @@ buildEnv {
   pname = "gitweb";
 
   ignoreCollisions = true;
-  paths = lib.optional gitwebTheme gitwebThemeSrc ++ [ "${git}/share/gitweb" ];
+  paths = lib.optional gitwebTheme gitwebThemeSrc ++ [ "${git.out}/share/gitweb" ];
 
   meta = removeAttrs git.meta [ "outputsToInstall" ] // {
     maintainers = [ ];
diff --git a/pkgs/by-name/sv/svn2git/package.nix b/pkgs/by-name/sv/svn2git/package.nix
index e5aadb8e949a..cd68b5c51435 100644
--- a/pkgs/by-name/sv/svn2git/package.nix
+++ b/pkgs/by-name/sv/svn2git/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     wrapProgram $out/bin/svn2git \
       --set RUBYLIB $out/lib \
-      --prefix PATH : ${gitSVN}/bin
+      --prefix PATH : ${gitSVN.out}/bin
   '';
 
   meta = {
diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index 3ec94eb3bbd1..bcc42275d2a1 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -59,7 +59,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     substituteInPlace weblate/vcs/git.py \
       --replace-fail \
         '_cmd: ClassVar[str] = "git"' \
-        '_cmd: ClassVar[str] = "${lib.getExe gitSVN}"'
+        '_cmd: ClassVar[str] = "${gitSVN.out}/bin/git"'
   '';
 
   patches = [
