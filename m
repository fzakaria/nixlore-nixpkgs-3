From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] z88dk : init at unstable-2018-02-20
Date: Sat, 17 Feb 2018 14:25:01 +0000
Message-ID: <35039.rc168922918@nixpkgs.nixlore.dev>
In-Reply-To: <35039.rc168922235@nixpkgs.nixlore.dev>
References: <35039@nixpkgs.nixlore.dev> <35039.rc168922235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35039#discussion_r168922918
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/z88dk/Makefile.patch b/pkgs/development/compilers/z88dk/Makefile.patch
> @@ -0,0 +1,60 @@
> [...]
> + 	    echo '#define EXEC_PREFIX "${EXEC_PREFIX}"' >> src/config.h; \
> + 	    echo '#define Z88DK_VERSION "unknown-unknown-${version}"' >> src/config.h; \
> +@@ -103,7 +103,7 @@
> + 	cd libsrc ; $(MAKE) install
> + 
> + install: install-clean
> +-	install -d $(DESTDIR)/$(prefix) $(DESTDIR)/$(prefix_share)/lib 
> ++	install -d $(DESTDIR)/$(prefix) $(DESTDIR)/$(prefix_share)/lib

nothing, something remove  trailing whitespaces and my diff is a bit bigger than it could. But btw, i'd prefer fix that upstream later.
