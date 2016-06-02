From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-locales fails to compile and install on a prefixed nix installation.
Date: Thu, 02 Jun 2016 07:22:17 +0000
Message-ID: <15910.c223215223@nixpkgs.nixlore.dev>
In-Reply-To: <15910@nixpkgs.nixlore.dev>
References: <15910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15910#issuecomment-223215223
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For any one else trying to use Nix on a non-prefix installation, this is what is required to get `glibc` to finish installation, so that one can use `sssd` which depends up on it. This essentially disables creating of locales-archive.

```
diff --git a/pkgs/development/libraries/glibc/locales.nix b/pkgs/development/libraries/glibc/locales.nix
index 994390c..a38cd0e 100644
--- a/pkgs/development/libraries/glibc/locales.nix
+++ b/pkgs/development/libraries/glibc/locales.nix
@@ -30,7 +30,7 @@ build null {
       mkdir -p $TMPDIR/"${stdenv.cc.libc.out}/lib/locale"

       # Hack to allow building of the locales (needed since glibc-2.12)
-      sed -i -e 's,^$(rtld-prefix) $(common-objpfx)locale/localedef,localedef --prefix='$TMPDIR',' ../glibc-2*/localedata/Makefile
+      sed -i -e 's,^$(rtld-prefix) $(common-objpfx)locale/localedef,localedef --no-archive --prefix='$TMPDIR',' ../glibc-2*/localedata/Makefile
     ''
       + stdenv.lib.optionalString (!allLocales) ''
       # Check that all locales to be built are supported
@@ -56,13 +56,13 @@ build null {

   installPhase =
     ''
-      mkdir -p "$out/lib/locale"
-      cp -v "$TMPDIR/$NIX_STORE/"*"/lib/locale/locale-archive" "$out/lib/locale"
+      # disabled
     '';

   setupHook = writeText "locales-setup-hook.sh"
     ''
-      export LOCALE_ARCHIVE=@out@/lib/locale/locale-archive
+      # disabled
     '';

   meta.description = "Locale information for the GNU C Library";
```

Warning: This does not fix the current issue.
