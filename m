From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] git: find the html manual through XDG_DATA_DIRS
Date: Sat, 10 Oct 2026 20:49:56 +0000
Message-ID: <572595.patch.ccf2cde793ba@nixpkgs.nixlore.dev>
In-Reply-To: <572595@nixpkgs.nixlore.dev>
References: <572595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572595/commits/ccf2cde793ba057a01719c180c8eddc3870f2fe6
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git help -w opens the html manual from a path that is compiled into
the git binary. That path is in the doc output, so every closure that
has git also has its 15 MiB html manual, even when nobody reads it.

A small patch makes git look for doc/git/<page>.html in each entry of
XDG_DATA_DIRS first, and use the compiled path only as a fallback.
This is the same way that git help finds the man pages through
MANPATH. The reference to the doc output is then removed, and doc is
added to meta.outputsToInstall, so that an installed git still has
its html manual.

On NixOS, documentation.doc.enable is true by default. It installs the
doc outputs and links share/doc into the system profile, which is in
XDG_DATA_DIRS. The patch is applied only when the manual is built.

Assisted-by: Claude Code (claude-opus-5)
---
 .../gi/git/html-path-xdg-data-dirs.patch      | 42 +++++++++++++++++++
 pkgs/by-name/gi/git/package.nix               | 15 ++++++-
 2 files changed, 56 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/gi/git/html-path-xdg-data-dirs.patch

diff --git a/pkgs/by-name/gi/git/html-path-xdg-data-dirs.patch b/pkgs/by-name/gi/git/html-path-xdg-data-dirs.patch
new file mode 100644
index 000000000000..f048bf99fbde
--- /dev/null
+++ b/pkgs/by-name/gi/git/html-path-xdg-data-dirs.patch
@@ -0,0 +1,42 @@
+diff --git a/builtin/help.c b/builtin/help.c
+index a140339..453366d 100644
+--- a/builtin/help.c
++++ b/builtin/help.c
+@@ -538,12 +538,37 @@ static void show_info_page(const char *page)
+ 	die(_("no info viewer handled the request"));
+ }
+ 
++static char *html_path_from_data_dirs(const char *page)
++{
++	const char *dirs = getenv("XDG_DATA_DIRS");
++	struct strbuf dir = STRBUF_INIT;
++	struct stat st;
++
++	while (dirs && *dirs) {
++		const char *end = strchrnul(dirs, ':');
++
++		if (end != dirs) {
++			strbuf_reset(&dir);
++			strbuf_add(&dir, dirs, end - dirs);
++			strbuf_addstr(&dir, "/doc/git");
++			if (!stat(mkpath("%s/%s.html", dir.buf, page), &st) &&
++			    S_ISREG(st.st_mode))
++				return strbuf_detach(&dir, NULL);
++		}
++		dirs = *end ? end + 1 : end;
++	}
++	strbuf_release(&dir);
++	return NULL;
++}
++
+ static void get_html_page_path(struct strbuf *page_path, const char *page)
+ {
+ 	struct stat st;
+ 	const char *path = html_path;
+ 	char *to_free = NULL;
+ 
++	if (!path)
++		path = to_free = html_path_from_data_dirs(page);
+ 	if (!path)
+ 		path = to_free = system_path(GIT_HTML_PATH);
+ 
diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 81c273c86107..4fbbde2d94fa 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -26,6 +26,7 @@
   tcl,
   tk,
   makeWrapper,
+  removeReferencesTo,
   libiconv,
   libiconvReal,
   pkgsHostHost,
@@ -146,7 +147,11 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   # Fix references to gettext.sh at runtime: hard-code it to
   # ${pkgs.gettext}/bin/gettext.sh instead of assuming gettext.sh is in $PATH
-  ++ lib.optional withGettext ./git-sh-i18n.patch;
+  ++ lib.optional withGettext ./git-sh-i18n.patch
+  ++ lib.optionals withManual [
+    # Find the html manual in $XDG_DATA_DIRS, so that git does not refer to $doc
+    ./html-path-xdg-data-dirs.patch
+  ];
 
   postPatch = ''
     substituteInPlace contrib/credential/libsecret/Makefile \
@@ -171,6 +176,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ]
   ++ lib.optionals withManual [
+    removeReferencesTo
     asciidoc
     texinfo
     xmlto
@@ -621,6 +627,12 @@ stdenv.mkDerivation (finalAttrs: {
     disable_test t7815-grep-binary
   '';
 
+  postFixup = lib.optionalString withManual ''
+    grep -rlF $doc $out | xargs remove-references-to -t $doc
+  '';
+
+  outputChecks.out.disallowedRequisites = lib.optional withManual "doc";
+
   stripDebugList = [
     "lib"
     "libexec"
@@ -678,6 +690,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     teams = [ lib.teams.security-review ];
     mainProgram = "git";
+    outputsToInstall = [ "out" ] ++ lib.optional withManual "doc";
     identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "git-scm" finalAttrs.version;
   };
 })
