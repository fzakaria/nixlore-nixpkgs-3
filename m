From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 80/83] tree-wide: /var/run -> /run
Date: Thu, 04 Oct 2018 07:17:29 +0000
Message-ID: <47856.patch.47d5e6b72015@nixpkgs.nixlore.dev>
In-Reply-To: <47856@nixpkgs.nixlore.dev>
References: <47856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47856/commits/47d5e6b7201568de0eadfd95d6426479c6507e96
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/mcron/install-vixie-programs.patch | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/mcron/install-vixie-programs.patch b/pkgs/tools/system/mcron/install-vixie-programs.patch
index d268ecb4a0ab..0a46d60045ca 100644
--- a/pkgs/tools/system/mcron/install-vixie-programs.patch
+++ b/pkgs/tools/system/mcron/install-vixie-programs.patch
@@ -1,5 +1,5 @@
 This patch allows us to install the Vixie-compatible binaries as
-non-root without creating /var/run, etc.
+non-root without creating /run, etc.
 
 --- mcron-1.0.6/makefile.in	2010-06-19 20:44:17.000000000 +0200
 +++ mcron-1.0.6/makefile.in	2010-07-04 16:16:25.000000000 +0200
@@ -14,7 +14,7 @@ non-root without creating /var/run, etc.
         rm -f $(fpp)crontab$(EXEEXT) > /dev/null 2>&1; \
         $(INSTALL) --mode='u=rwxs,og=rx' mcron$(EXEEXT) $(fpp)crontab$(EXEEXT); \
 -       $(INSTALL) -d --mode='u=rwx' $(DESTDIR)/var/cron; \
--       $(INSTALL) -d --mode='u=rwx,og=rx' $(DESTDIR)/var/run; \
+-       $(INSTALL) -d --mode='u=rwx,og=rx' $(DESTDIR)/run; \
 -       $(INSTALL) -d --mode='u=rwx,og=rx' $(DESTDIR)@GUILE_SITE@; \
 -       $(INSTALL) -d --mode='u=rwx,og=rx' $(DESTDIR)@GUILE_SITE@/mcron; \
      elif [ "x@NO_VIXIE_CLOBBER@" = "xyes" ]; then \
