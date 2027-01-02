From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "git: compress closure"
Date: Sat, 02 Jan 2027 01:59:26 +0000
Message-ID: <610395.patch.18bd279f8976@nixpkgs.nixlore.dev>
In-Reply-To: <610395@nixpkgs.nixlore.dev>
References: <610395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610395/commits/18bd279f897603dc0908575c4bd3edc02e42b953
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/weblate.nix   |  2 +-
 .../build-support/rust/fetch-cargo-vendor.nix |  4 +-
 pkgs/build-support/src-only/default.nix       |  6 +-
 pkgs/by-name/di/diff-so-fancy/package.nix     |  2 +-
 pkgs/by-name/gi/git-doc/package.nix           |  1 -
 .../gi/git/exec-path-from-executable.patch    | 33 -------
 .../gi/git/html-path-xdg-data-dirs.patch      | 76 --------------
 pkgs/by-name/gi/git/package.nix               | 98 +++++--------------
 pkgs/by-name/gi/gitBootstrap/package.nix      | 26 -----
 pkgs/by-name/gi/gitFull/package.nix           |  4 +-
 pkgs/by-name/gi/gitMinimal/package.nix        | 28 +++++-
 pkgs/by-name/gi/gitSVN/package.nix            |  2 +-
 pkgs/by-name/gi/gitweb/package.nix            |  4 +-
 pkgs/by-name/sv/svn2git/package.nix           |  2 +-
 pkgs/by-name/we/weblate/package.nix           |  2 +-
 .../python-modules/hatch-vcs/default.nix      |  4 +-
 pkgs/top-level/all-packages.nix               |  2 +-
 17 files changed, 64 insertions(+), 232 deletions(-)
 delete mode 100644 pkgs/by-name/gi/git/exec-path-from-executable.patch
 delete mode 100644 pkgs/by-name/gi/git/html-path-xdg-data-dirs.patch
 delete mode 100644 pkgs/by-name/gi/gitBootstrap/package.nix

diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
index ddde578d9bd5..6836390ece81 100644
--- a/nixos/modules/services/web-apps/weblate.nix
+++ b/nixos/modules/services/web-apps/weblate.nix
@@ -143,7 +143,7 @@ let
 
   # Packages needed at runtime
   weblatePath = with pkgs; [
-    gitSVN.out
+    gitSVN
     subversion
     gettext
     fontconfig
diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
index 6dbf9b424056..10abe647eb50 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
+++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
@@ -6,7 +6,7 @@
   writers,
   python3Packages,
   cargo,
-  gitBootstrap,
+  gitMinimal,
   nix-prefetch-git,
   cacert,
 }:
@@ -15,7 +15,7 @@ let
   replaceWorkspaceValues = callPackage ./replace-workspace-values.nix { };
 
   nix-prefetch-git' = nix-prefetch-git.override {
-    git = gitBootstrap;
+    git = gitMinimal;
     # break loop of nix-prefetch-git -> git-lfs -> asciidoctor -> ruby (yjit) -> fetchCargoVendor -> nix-prefetch-git
     # Cargo does not currently handle git-lfs: https://github.com/rust-lang/cargo/issues/9692
     git-lfs = null;
diff --git a/pkgs/build-support/src-only/default.nix b/pkgs/build-support/src-only/default.nix
index 7b51e94e9177..bb91c6b4bba9 100644
--- a/pkgs/build-support/src-only/default.nix
+++ b/pkgs/build-support/src-only/default.nix
@@ -74,10 +74,6 @@ let
     // lib.optionalAttrs (lib.isAttrs args.outputChecks or null) {
       # If the original derivation includes outputChecks for output we are removing, we need to reset it to an empty check.
       outputChecks = { };
-    }
-    // lib.optionalAttrs (args ? meta.outputsToInstall) {
-      # outputsToInstall may name an output we are removing, so let it default to out.
-      meta = removeAttrs args.meta [ "outputsToInstall" ];
     };
 in
 
@@ -90,7 +86,7 @@ in
 # that drvAttrs is equivalent to the arguments passed to mkDerivation.
 # See https://github.com/NixOS/nixpkgs/issues/269539.
 if lib.isDerivation attrs && attrs ? overrideAttrs then
-  (attrs.out or attrs).overrideAttrs (_finalAttrs: prevAttrs: argsToOverride prevAttrs)
+  attrs.overrideAttrs (_finalAttrs: prevAttrs: argsToOverride prevAttrs)
 else
   let
     # If we don't have overrideAttrs, it is extremely unlikely that we are seeing
diff --git a/pkgs/by-name/di/diff-so-fancy/package.nix b/pkgs/by-name/di/diff-so-fancy/package.nix
index bbbe83919416..5114a154a21b 100644
--- a/pkgs/by-name/di/diff-so-fancy/package.nix
+++ b/pkgs/by-name/di/diff-so-fancy/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # ncurses is needed for `tput`
     wrapProgram $out/lib/diff-so-fancy/diff-so-fancy \
-      --prefix PATH : "${git.out}/share/git/contrib/diff-highlight" \
+      --prefix PATH : "${git}/share/git/contrib/diff-highlight" \
       --prefix PATH : "${git}/bin" \
       --prefix PATH : "${coreutils}/bin" \
       --prefix PATH : "${ncurses.out}/bin"
diff --git a/pkgs/by-name/gi/git-doc/package.nix b/pkgs/by-name/gi/git-doc/package.nix
index da1199f0f3db..dd440383ce1a 100644
--- a/pkgs/by-name/gi/git-doc/package.nix
+++ b/pkgs/by-name/gi/git-doc/package.nix
@@ -6,7 +6,6 @@ if gitFull ? doc then
       This package contains additional documentation (HTML and text files) that
       are referenced in the man pages of Git.
     '';
-    priority = 10;
   } gitFull.doc
 else
   throw "'git-doc' can't be evaluated as 'gitFull doesn't expose a 'doc' attribute"
diff --git a/pkgs/by-name/gi/git/exec-path-from-executable.patch b/pkgs/by-name/gi/git/exec-path-from-executable.patch
deleted file mode 100644
index ede8a902449e..000000000000
--- a/pkgs/by-name/gi/git/exec-path-from-executable.patch
+++ /dev/null
@@ -1,33 +0,0 @@
---- a/exec-cmd.c
-+++ b/exec-cmd.c
-@@ -309,6 +309,21 @@
- 	setenv(EXEC_PATH_ENVIRONMENT, exec_path, 1);
- }
- 
-+static char *exec_path_from_executable(void)
-+{
-+	struct strbuf buf = STRBUF_INIT;
-+	struct stat st;
-+
-+	if (strbuf_realpath(&buf, "/proc/self/exe", 0) &&
-+	    strbuf_strip_suffix(&buf, "/bin/git")) {
-+		strbuf_addstr(&buf, "/libexec/git-core");
-+		if (!stat(buf.buf, &st) && S_ISDIR(st.st_mode))
-+			return strbuf_detach(&buf, NULL);
-+	}
-+	strbuf_release(&buf);
-+	return NULL;
-+}
-+
- /* Returns the highest-priority location to look for git programs. */
- const char *git_exec_path(void)
- {
-@@ -317,6 +332,8 @@
- 		if (env && *env)
- 			exec_path_value = xstrdup(env);
- 		else
-+			exec_path_value = exec_path_from_executable();
-+		if (!exec_path_value)
- 			exec_path_value = system_path(GIT_EXEC_PATH);
- 	}
- 	return exec_path_value;
diff --git a/pkgs/by-name/gi/git/html-path-xdg-data-dirs.patch b/pkgs/by-name/gi/git/html-path-xdg-data-dirs.patch
deleted file mode 100644
index 19d260404cd8..000000000000
--- a/pkgs/by-name/gi/git/html-path-xdg-data-dirs.patch
+++ /dev/null
@@ -1,76 +0,0 @@
---- a/builtin/help.c
-+++ b/builtin/help.c
-@@ -5,6 +5,7 @@
- #define USE_THE_REPOSITORY_VARIABLE
- 
- #include "builtin.h"
-+#include "abspath.h"
- #include "config.h"
- #include "environment.h"
- #include "exec-cmd.h"
-@@ -538,6 +539,29 @@
- 	die(_("no info viewer handled the request"));
- }
- 
-+char *html_path_from_data_dirs(const char *page)
-+{
-+	const char *dirs = getenv("XDG_DATA_DIRS");
-+	struct strbuf dir = STRBUF_INIT;
-+	struct stat st;
-+
-+	while (dirs && *dirs) {
-+		const char *end = strchrnul(dirs, ':');
-+
-+		if (end != dirs && is_absolute_path(dirs)) {
-+			strbuf_reset(&dir);
-+			strbuf_add(&dir, dirs, end - dirs);
-+			strbuf_addstr(&dir, "/doc/git");
-+			if (!stat(mkpath("%s/%s.html", dir.buf, page), &st) &&
-+			    S_ISREG(st.st_mode))
-+				return strbuf_detach(&dir, NULL);
-+		}
-+		dirs = *end ? end + 1 : end;
-+	}
-+	strbuf_release(&dir);
-+	return NULL;
-+}
-+
- static void get_html_page_path(struct strbuf *page_path, const char *page)
- {
- 	struct stat st;
-@@ -545,6 +569,8 @@
- 	char *to_free = NULL;
- 
- 	if (!path)
-+		path = to_free = html_path_from_data_dirs(page);
-+	if (!path)
- 		path = to_free = system_path(GIT_HTML_PATH);
- 
- 	/*
---- a/builtin.h
-+++ b/builtin.h
-@@ -197,6 +197,7 @@
- int cmd_grep(int argc, const char **argv, const char *prefix, struct repository *repo);
- int cmd_hash_object(int argc, const char **argv, const char *prefix, struct repository *repo);
- int cmd_help(int argc, const char **argv, const char *prefix, struct repository *repo);
-+char *html_path_from_data_dirs(const char *page);
- int cmd_history(int argc, const char **argv, const char *prefix, struct repository *repo);
- int cmd_hook(int argc, const char **argv, const char *prefix, struct repository *repo);
- int cmd_index_pack(int argc, const char **argv, const char *prefix, struct repository *repo);
---- a/git.c
-+++ b/git.c
-@@ -184,7 +184,13 @@
- 				exit(0);
- 			}
- 		} else if (!strcmp(cmd, "--html-path")) {
--			print_system_path(GIT_HTML_PATH);
-+			char *path = html_path_from_data_dirs("git");
-+
-+			if (path)
-+				puts(path);
-+			else
-+				print_system_path(GIT_HTML_PATH);
-+			free(path);
- 			trace2_cmd_name("_query_");
- 			exit(0);
- 		} else if (!strcmp(cmd, "--man-path")) {
diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index d4edce397650..64fb881050b2 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -27,7 +27,6 @@
   tcl,
   tk,
   makeWrapper,
-  removeReferencesTo,
   libiconv,
   libiconvReal,
   pkgsHostHost,
@@ -40,7 +39,7 @@
   guiSupport ? false,
   # Disable the manual since libxslt doesn't seem to parse the files correctly.
   withManual ? !stdenv.hostPlatform.useLLVM,
-  pythonSupport ? lib.meta.availableOn stdenv.hostPlatform python3 && !python3.meta.broken,
+  pythonSupport ? true,
   withpcre2 ? true,
   sendEmailSupport ? perlSupport,
   nixosTests,
@@ -117,15 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-8LC/iSZLm9LhxkA2PnUpZDmJ2nYoFgBHPFB0XNNKYH8=";
   };
 
-  # $bin is git without its perl and python commands; $out is all of git and
-  # links to $bin. bin comes first, so that "${git}" is the small one.
-  outputs = [
-    "bin"
-    "out"
-  ]
-  ++ lib.optional withManual "doc";
-  outputLib = "bin";
-  outputDoc = if withManual then "doc" else "bin";
+  outputs = [ "out" ] ++ lib.optional withManual "doc";
   separateDebugInfo = true;
   __structuredAttrs = true;
 
@@ -156,7 +147,6 @@ stdenv.mkDerivation (finalAttrs: {
     ./docbook2texi.patch
     # Do not search for sendmail in /usr, only in $PATH
     ./git-send-email-honor-PATH.patch
-    ./exec-path-from-executable.patch
     # The 'total N' header from ls -l is unstable on ZFS and similar
     # filesystems, causing spurious failures.
     # https://github.com/NixOS/nixpkgs/issues/498789
@@ -173,11 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   # Fix references to gettext.sh at runtime: hard-code it to
   # ${pkgs.gettext}/bin/gettext.sh instead of assuming gettext.sh is in $PATH
-  ++ lib.optional withGettext ./git-sh-i18n.patch
-  ++ lib.optionals withManual [
-    # Find the html manual in $XDG_DATA_DIRS, so that git does not refer to $doc
-    ./html-path-xdg-data-dirs.patch
-  ];
+  ++ lib.optional withGettext ./git-sh-i18n.patch;
 
   postPatch = ''
     substituteInPlace contrib/credential/libsecret/Makefile \
@@ -203,7 +189,6 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ]
   ++ lib.optionals withManual [
-    removeReferencesTo
     asciidoc
     texinfo
     xmlto
@@ -269,8 +254,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   makeFlags = [
-    "prefix=\${bin}"
-    "gitwebdir=\${out}/share/gitweb"
+    "prefix=\${out}"
     "ZLIB_NG=1"
   ]
   # Git does not allow setting a shell separately for building and run-time.
@@ -348,20 +332,22 @@ stdenv.mkDerivation (finalAttrs: {
 
   preInstall =
     lib.optionalString osxkeychainSupport ''
-      install -Dm755 -t $bin/libexec/git-core contrib/credential/osxkeychain/git-credential-osxkeychain
+      mkdir -p $out/libexec/git-core
+      ln -s $out/share/git/contrib/credential/osxkeychain/git-credential-osxkeychain $out/libexec/git-core/
 
       # ideally unneeded, but added for backwards compatibility
-      mkdir -p $bin/bin
-      ln -s $bin/libexec/git-core/git-credential-osxkeychain $bin/bin/
+      mkdir -p $out/bin
+      ln -s $out/libexec/git-core/git-credential-osxkeychain $out/bin/
 
       rm -f $PWD/contrib/credential/osxkeychain/git-credential-osxkeychain.o
     ''
     + lib.optionalString withLibsecret ''
-      install -Dm755 -t $bin/libexec/git-core contrib/credential/libsecret/git-credential-libsecret
+      mkdir -p $out/libexec/git-core
+      ln -s $out/share/git/contrib/credential/libsecret/git-credential-libsecret $out/libexec/git-core/
 
       # ideally unneeded, but added for backwards compatibility
-      mkdir -p $bin/bin
-      ln -s $bin/libexec/git-core/git-credential-libsecret $bin/bin/
+      mkdir -p $out/bin
+      ln -s $out/libexec/git-core/git-credential-libsecret $out/bin/
 
       rm -f $PWD/contrib/credential/libsecret/git-credential-libsecret.o
     '';
@@ -380,18 +366,11 @@ stdenv.mkDerivation (finalAttrs: {
     make -C contrib/subtree "''${flagsArray[@]}" install ${lib.optionalString withManual "install-doc"}
     rm -rf contrib/subtree
 
-    # Everything that needs perl or python goes to $out.
-    for prog in $(sed -n 's/^SCRIPT_\(PERL\|PYTHON\) += \(.*\)\.\(perl\|py\)$/\2/p' Makefile) git-instaweb; do
-      moveToOutput libexec/git-core/$prog "$out"
-    done
-    rm $bin/bin/git-cvsserver
-
     # Install contrib stuff.
-    mkdir -p $bin/share/git/contrib $out/share/git
+    mkdir -p $out/share/git
     cp -a contrib $out/share/git/
-    mv $out/share/git/contrib/completion $bin/share/git/contrib/
-    mkdir -p $bin/share/bash-completion/completions
-    ln -s $bin/share/git/contrib/completion/git-prompt.sh $bin/share/bash-completion/completions/
+    mkdir -p $out/share/bash-completion/completions
+    ln -s $out/share/git/contrib/completion/git-prompt.sh $out/share/bash-completion/completions/
 
     # Fix references to the perl, sed, awk and various coreutil binaries used by
     # shell scripts that git calls (e.g. filter-branch)
@@ -411,12 +390,12 @@ stdenv.mkDerivation (finalAttrs: {
     EOS
     )"
     perl -0777 -i -pe "$SCRIPT" \
-      $bin/libexec/git-core/git-{sh-setup,filter-branch,merge-octopus,mergetool,quiltimport,request-pull,submodule,subtree,web--browse}
+      $out/libexec/git-core/git-{sh-setup,filter-branch,merge-octopus,mergetool,quiltimport,request-pull,submodule,subtree,web--browse}
 
 
     # Also put git-http-backend into $PATH, so that we can use smart
     # HTTP(s) transports for pushing
-    ln -s $bin/libexec/git-core/git-http-backend${stdenv.hostPlatform.extensions.executable} $bin/bin/git-http-backend
+    ln -s $out/libexec/git-core/git-http-backend${stdenv.hostPlatform.extensions.executable} $out/bin/git-http-backend
   ''
   + lib.optionalString perlSupport ''
     makeWrapper $out/share/git/contrib/git-jump/git-jump $out/bin/git-jump \
@@ -425,6 +404,8 @@ stdenv.mkDerivation (finalAttrs: {
     # wrap perl commands
     makeWrapper "$out/share/git/contrib/credential/netrc/git-credential-netrc.perl" $out/libexec/git-core/git-credential-netrc \
                 --set PERL5LIB   "$out/${perlPackages.perl.libPrefix}:${perlPackages.makePerlPath perlLibs}"
+    # ideally unneeded, but added for backwards compatibility
+    ln -s $out/libexec/git-core/git-credential-netrc $out/bin/
 
     wrapProgram $out/libexec/git-core/git-cvsimport \
                 --set GITPERLLIB "$out/${perlPackages.perl.libPrefix}:${perlPackages.makePerlPath perlLibs}"
@@ -492,21 +473,21 @@ stdenv.mkDerivation (finalAttrs: {
         for prog in bin/gitk libexec/git-core/{git-gui,git-citool,git-gui--askpass}; do
           sed -i -e "s|exec 'wish'|exec '${tk}/bin/wish'|g" \
                  -e "s|exec wish|exec '${tk}/bin/wish'|g" \
-                 "$bin/$prog"
+                 "$out/$prog"
         done
-        ln -s $bin/share/git/contrib/completion/git-completion.bash $bin/share/bash-completion/completions/gitk
+        ln -s $out/share/git/contrib/completion/git-completion.bash $out/share/bash-completion/completions/gitk
       ''
     else
       ''
         for prog in bin/gitk libexec/git-core/git-gui; do
-          rm "$bin/$prog"
+          rm "$out/$prog"
         done
       ''
   )
   + lib.optionalString osxkeychainSupport ''
     # enable git-credential-osxkeychain on darwin if desired (default)
-    mkdir -p $bin/etc
-    cat > $bin/etc/gitconfig << EOF
+    mkdir -p $out/etc
+    cat > $out/etc/gitconfig << EOF
     [credential]
       helper = osxkeychain
     EOF
@@ -658,36 +639,6 @@ stdenv.mkDerivation (finalAttrs: {
     disable_test t7815-grep-binary
   '';
 
-  postFixup =
-    # sample hooks are inert until renamed, so they must not pull perl into $bin.
-    lib.optionalString perlSupport ''
-      hooks=$bin/share/git-core/templates/hooks
-      substituteInPlace $hooks/fsmonitor-watchman.sample \
-        --replace-fail "#!${perlPackages.perl}/bin/perl" "#!/usr/bin/env perl"
-      substituteInPlace $hooks/prepare-commit-msg.sample $hooks/pre-rebase.sample \
-        --replace-fail "${perlPackages.perl}/bin/perl" perl
-    ''
-    # git finds the commands of $out through $PATH, not through its exec path.
-    + ''
-      mkdir -p $out/bin
-      for prog in $out/libexec/git-core/*; do
-        ln -s ../libexec/git-core/''${prog##*/} $out/bin/
-      done
-      cp -rs $bin/* $out/
-    ''
-    + lib.optionalString withManual ''
-      grep -rlF $doc $bin | xargs remove-references-to -t $doc
-    ''
-    + ''
-      rm $out/bin/git
-      cp $bin/bin/git $out/bin/git
-    '';
-
-  outputChecks.bin.disallowedRequisites =
-    lib.optional perlSupport perlPackages.perl
-    ++ lib.optional pythonSupport python3
-    ++ lib.optional withManual "doc";
-
   stripDebugList = [
     "lib"
     "libexec"
@@ -745,7 +696,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     teams = [ lib.teams.security-review ];
     mainProgram = "git";
-    outputsToInstall = [ "out" ] ++ lib.optional withManual "doc";
     identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "git-scm" finalAttrs.version;
   };
 })
diff --git a/pkgs/by-name/gi/gitBootstrap/package.nix b/pkgs/by-name/gi/gitBootstrap/package.nix
deleted file mode 100644
index 55afa8ecde3d..000000000000
--- a/pkgs/by-name/gi/gitBootstrap/package.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  git,
-  stdenv,
-  buildPackages,
-  curl,
-  curlMinimal,
-  ...
-}@args:
-git.override (
-  {
-    withManual = false;
-    osxkeychainSupport = false;
-    pythonSupport = false;
-    perlSupport = false;
-    rustSupport = false; # Needed for bootstrap
-    withpcre2 = false;
-    cargo = buildPackages.cargo.override { auditable = false; }; # Break `cargo-auditable` -> `fetch-cargo-vendor` -> `nix-prefetch-git` -> `gitMinimal` cycle`
-    curl = if stdenv.hostPlatform.isFreeBSD then curlMinimal else curl; # Needed for FreeBSD bootstrap
-  }
-  // removeAttrs args [
-    "git"
-    "cargo"
-    "curl"
-    "curlMinimal"
-  ]
-)
diff --git a/pkgs/by-name/gi/gitFull/package.nix b/pkgs/by-name/gi/gitFull/package.nix
index 1bd110a14c75..c33ab1adfb43 100644
--- a/pkgs/by-name/gi/gitFull/package.nix
+++ b/pkgs/by-name/gi/gitFull/package.nix
@@ -1,5 +1,5 @@
 { git, stdenv, ... }@args:
-(git.override (
+git.override (
   {
     svnSupport = stdenv.buildPlatform == stdenv.hostPlatform;
     guiSupport = true;
@@ -8,4 +8,4 @@
     withLibsecret = !stdenv.hostPlatform.isDarwin;
   }
   // removeAttrs args [ "git" ]
-)).out
+)
diff --git a/pkgs/by-name/gi/gitMinimal/package.nix b/pkgs/by-name/gi/gitMinimal/package.nix
index feb848c52a2a..50ee182426e0 100644
--- a/pkgs/by-name/gi/gitMinimal/package.nix
+++ b/pkgs/by-name/gi/gitMinimal/package.nix
@@ -1,3 +1,25 @@
-# the perl and python commands of git are in its out output, so its bin
-# output is minimal. Use gitBootstrap where a dependency on rustc is a cycle.
-{ git, ... }@args: (git.override (removeAttrs args [ "git" ])).bin
+{
+  git,
+  stdenv,
+  buildPackages,
+  curl,
+  curlMinimal,
+  ...
+}@args:
+git.override (
+  {
+    withManual = false;
+    osxkeychainSupport = false;
+    pythonSupport = false;
+    perlSupport = false;
+    withpcre2 = false;
+    cargo = buildPackages.cargo.override { auditable = false; }; # Break `cargo-auditable` -> `fetch-cargo-vendor` -> `nix-prefetch-git` -> `gitMinimal` cycle`
+    curl = if stdenv.hostPlatform.isFreeBSD then curlMinimal else curl; # Needed for FreeBSD bootstrap
+  }
+  // removeAttrs args [
+    "git"
+    "cargo"
+    "curl"
+    "curlMinimal"
+  ]
+)
diff --git a/pkgs/by-name/gi/gitSVN/package.nix b/pkgs/by-name/gi/gitSVN/package.nix
index 4105b2fa278a..5841c7310ecf 100644
--- a/pkgs/by-name/gi/gitSVN/package.nix
+++ b/pkgs/by-name/gi/gitSVN/package.nix
@@ -1 +1 @@
-{ git, ... }@args: (git.override ({ svnSupport = true; } // removeAttrs args [ "git" ])).out
+{ git, ... }@args: git.override ({ svnSupport = true; } // removeAttrs args [ "git" ])
diff --git a/pkgs/by-name/gi/gitweb/package.nix b/pkgs/by-name/gi/gitweb/package.nix
index aea900a53d78..1fe1b6560df8 100644
--- a/pkgs/by-name/gi/gitweb/package.nix
+++ b/pkgs/by-name/gi/gitweb/package.nix
@@ -25,9 +25,9 @@ buildEnv {
   pname = "gitweb";
 
   ignoreCollisions = true;
-  paths = lib.optional gitwebTheme gitwebThemeSrc ++ [ "${git.out}/share/gitweb" ];
+  paths = lib.optional gitwebTheme gitwebThemeSrc ++ [ "${git}/share/gitweb" ];
 
-  meta = removeAttrs git.meta [ "outputsToInstall" ] // {
+  meta = git.meta // {
     maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/sv/svn2git/package.nix b/pkgs/by-name/sv/svn2git/package.nix
index cd68b5c51435..e5aadb8e949a 100644
--- a/pkgs/by-name/sv/svn2git/package.nix
+++ b/pkgs/by-name/sv/svn2git/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     wrapProgram $out/bin/svn2git \
       --set RUBYLIB $out/lib \
-      --prefix PATH : ${gitSVN.out}/bin
+      --prefix PATH : ${gitSVN}/bin
   '';
 
   meta = {
diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index bcc42275d2a1..3ec94eb3bbd1 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -59,7 +59,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     substituteInPlace weblate/vcs/git.py \
       --replace-fail \
         '_cmd: ClassVar[str] = "git"' \
-        '_cmd: ClassVar[str] = "${gitSVN.out}/bin/git"'
+        '_cmd: ClassVar[str] = "${lib.getExe gitSVN}"'
   '';
 
   patches = [
diff --git a/pkgs/development/python-modules/hatch-vcs/default.nix b/pkgs/development/python-modules/hatch-vcs/default.nix
index ed728610675a..8e96371db704 100644
--- a/pkgs/development/python-modules/hatch-vcs/default.nix
+++ b/pkgs/development/python-modules/hatch-vcs/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   pytestCheckHook,
-  gitBootstrap,
+  gitMinimal,
   hatchling,
   setuptools-scm,
 
@@ -32,7 +32,7 @@ buildPythonPackage rec {
   inherit doCheck;
 
   nativeCheckInputs = [
-    gitBootstrap
+    gitMinimal
     pytestCheckHook
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c98b6185cfa..bca3fd63fd29 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -440,7 +440,7 @@ with pkgs;
 
   fetchgit =
     (callPackage ../build-support/fetchgit {
-      git = buildPackages.gitBootstrap;
+      git = buildPackages.gitMinimal;
       cacert = buildPackages.cacert;
       git-lfs = buildPackages.git-lfs;
     })
