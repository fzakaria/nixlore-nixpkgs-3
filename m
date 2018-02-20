From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] z88dk : init at unstable-2018-02-20
Date: Tue, 20 Feb 2018 22:45:40 +0000
Message-ID: <35039.rc169485429@nixpkgs.nixlore.dev>
In-Reply-To: <35039.rc168922235@nixpkgs.nixlore.dev>
References: <35039@nixpkgs.nixlore.dev> <35039.rc168922235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35039#discussion_r169485429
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

ok. As you can see, i commit upstream project i do nix derivation, but sometime, i don't want to waste time to argue , and this patch was some of waste of time. They modify this makefile very often, since z88dk team are in a newlib , new compatibility with sdcc and so, that this was just a not so quick fix to let it works in nix and make stuff with.
