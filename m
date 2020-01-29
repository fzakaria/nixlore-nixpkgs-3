From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnugp22: try to fix dates (r13y)
Date: Wed, 29 Jan 2020 18:09:07 +0000
Message-ID: <78781.patch.0d964c1ade34@nixpkgs.nixlore.dev>
In-Reply-To: <78781@nixpkgs.nixlore.dev>
References: <78781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78781/commits/0d964c1ade349b6c456e8e8ae1410e0b14cb46e3
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't work, though, and man pages in $out/share/man/ still use
today's date.
---
 ...se-a-substitutable-SOURCE_DATE_EPOCH.patch | 50 +++++++++++++++++++
 pkgs/tools/security/gnupg/22.nix              | 13 +++++
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/tools/security/gnupg/0001-mkdefsinc-use-a-substitutable-SOURCE_DATE_EPOCH.patch

diff --git a/pkgs/tools/security/gnupg/0001-mkdefsinc-use-a-substitutable-SOURCE_DATE_EPOCH.patch b/pkgs/tools/security/gnupg/0001-mkdefsinc-use-a-substitutable-SOURCE_DATE_EPOCH.patch
new file mode 100644
index 000000000000..f412aa820969
--- /dev/null
+++ b/pkgs/tools/security/gnupg/0001-mkdefsinc-use-a-substitutable-SOURCE_DATE_EPOCH.patch
@@ -0,0 +1,50 @@
+From: Graham Christensen <graham@grahamc.com>
+Date: Wed, 29 Jan 2020 12:42:43 -0500
+Subject: [PATCH] mkdefsinc: use a substitutable SOURCE_DATE_EPOCH for
+ timestamps
+
+For reproducibility, of course.
+---
+ doc/mkdefsinc.c | 6 ++++--
+ 1 file changed, 4 insertions(+), 2 deletions(-)
+
+diff --git a/doc/mkdefsinc.c b/doc/mkdefsinc.c
+index b8fbed6..1d7ee09 100644
+--- a/doc/mkdefsinc.c
++++ b/doc/mkdefsinc.c
+@@ -105,6 +105,7 @@ get_date_from_files (char **files)
+   struct tm *tp;
+   int errors = 0;
+   time_t stamp = 0;
++  time_t source_date_stamp = @SOURCE_DATE_EPOCH@;
+   char *result;
+
+   for (; (file = *files); files++)
+@@ -130,7 +131,7 @@ get_date_from_files (char **files)
+   if (usedfile)
+     fprintf (stderr, PGM ": taking date from '%s'\n", usedfile);
+
+-  tp = gmtime (&stamp);
++  tp = gmtime (&source_date_stamp);
+   if (!tp)
+     return NULL;
+   result = xmalloc (4+1+2+1+2+1);
+@@ -232,6 +233,7 @@ main (int argc, char **argv)
+
+   if (opt_date && *opt_date)
+     {
++      time_t source_date_stamp = @SOURCE_DATE_EPOCH@;
+       time_t stamp;
+       struct tm *tp;
+
+@@ -241,7 +243,7 @@ main (int argc, char **argv)
+           opt_date[10] = 0;
+         }
+       else if ((stamp = strtoul (opt_date, NULL, 10)) > 0
+-               && (tp = gmtime (&stamp)))
++               && (tp = gmtime (&source_date_stamp)))
+         {
+           p = xmalloc (4+1+2+1+2+1);
+           snprintf (p, 4+1+2+1+2+1, "%04d-%02d-%02d",
+--
+2.23.1
diff --git a/pkgs/tools/security/gnupg/22.nix b/pkgs/tools/security/gnupg/22.nix
index 9aa92fd6829f..61bbc07fd116 100644
--- a/pkgs/tools/security/gnupg/22.nix
+++ b/pkgs/tools/security/gnupg/22.nix
@@ -33,8 +33,21 @@ stdenv.mkDerivation rec {
   patches = [
     ./fix-libusb-include-path.patch
     ./0001-dirmngr-Only-use-SKS-pool-CA-for-SKS-pool.patch
+    ./0001-mkdefsinc-use-a-substitutable-SOURCE_DATE_EPOCH.patch
   ];
   postPatch = ''
+    configureFlags="$configureFlags --enable-build-timestamp=$(date -u +%Y-%m-%dT%H:%M+0000 --date=@$SOURCE_DATE_EPOCH)"
+
+    # set the value directly. The resulting line looks like date=`date +20191207-110505`, but
+    # maybe slightly less brittle?
+    sed -i 's#+%Y%m%d-%H%M%S#'"+$(date -u +%Y%m%d-%H%M%S --date=@$SOURCE_DATE_EPOCH)"'#' m4/autobuild.m4 configure
+
+    substituteInPlace ./doc/mkdefsinc.c \
+      --replace "@SOURCE_DATE_EPOCH@" "$SOURCE_DATE_EPOCH"
+
+    # see https://build.opensuse.org/request/show/639831
+    find doc -type f -name '*.texi' -print0 | xargs -0 touch -d@$SOURCE_DATE_EPOCH
+
     sed -i 's,hkps://hkps.pool.sks-keyservers.net,hkps://keys.openpgp.org,g' \
         configure doc/dirmngr.texi doc/gnupg.info-1
   '' + stdenv.lib.optionalString ( stdenv.isLinux && pcsclite != null) ''
