From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git package unnecessarily depends on GCC
Date: Sat, 06 Jul 2019 15:38:54 +0000
Message-ID: <64350.c508935101@nixpkgs.nixlore.dev>
In-Reply-To: <64350@nixpkgs.nixlore.dev>
References: <64350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64350#issuecomment-508935101
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream commit that breaks it is: https://github.com/git/git/commit/40af14683432285b94407e8488eab6942d0779dc
But I don't see why.

N.B. They broke the (Nix) build around here as well, use this to get it working:
```diff
diff --git a/contrib/subtree/Makefile b/contrib/subtree/Makefile
index 6906aae441..eaee2ac8d6 100644
--- a/contrib/subtree/Makefile
+++ b/contrib/subtree/Makefile
@@ -4,7 +4,7 @@ all::
 -include ../../config.mak.autogen
 -include ../../config.mak
 
-prefix ?= /usr/local
+prefix ?= $(out)
 gitexecdir ?= $(prefix)/libexec/git-core
 mandir ?= $(prefix)/share/man
 man1dir ?= $(mandir)/man1
```
