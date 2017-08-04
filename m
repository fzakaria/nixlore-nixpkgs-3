From: "mitchty" <mitchty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build libgcrypt on osx 10.12 (probably others) due to -O2 passed in via libtool
Date: Fri, 04 Aug 2017 17:23:54 +0000
Message-ID: <27906.c320305941@nixpkgs.nixlore.dev>
In-Reply-To: <27906@nixpkgs.nixlore.dev>
References: <27906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27906#issuecomment-320305941
X-GitHub-Login: mitchty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe a patch like so (untested so far):

```
diff --git a/random/jitterentropy-base.c b/random/jitterentropy-base.c
index dc907b29..9e97cbe8 100644
--- a/random/jitterentropy-base.c
+++ b/random/jitterentropy-base.c
@@ -51,6 +51,7 @@

 #undef _FORTIFY_SOURCE
 #pragma GCC optimize ("O0")
+#pragma clang optimize off

 #include "jitterentropy.h"

@@ -787,3 +788,5 @@ uint64_t jent_lfsr_var_stat(struct rand_data *ec, unsigned int min)
 	return ((time2 - time));
 }
 #endif /* CONFIG_CRYPTO_CPU_JITTERENTROPY_STAT */
+
+#pragma clang optimize on
```
