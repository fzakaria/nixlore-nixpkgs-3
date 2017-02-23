From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fixup! fixup! Add example on how to override compile flags for a package
Date: Thu, 23 Feb 2017 21:15:02 +0000
Message-ID: <23123.patch.30251c9b0f2d@nixpkgs.nixlore.dev>
In-Reply-To: <23123@nixpkgs.nixlore.dev>
References: <23123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23123/commits/30251c9b0f2d07749360f0bde672cdab7a55890e
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/functions.xml b/doc/functions.xml
index 75a8699d46f7..7432f941269d 100644
--- a/doc/functions.xml
+++ b/doc/functions.xml
@@ -103,7 +103,7 @@
 
       <programlisting>optimizeWithFlag = pkg: flag:
         pkg.overrideAttrs (attrs: {
-          NIX_CFLAGS_COMPILE = (attrs.NIX_CFLAGS_COMPILE or "") + "${flag}";
+          NIX_CFLAGS_COMPILE = (attrs.NIX_CFLAGS_COMPILE or "") + " ${flag}";
         });
       </programlisting>
 
