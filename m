From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] z88dk : init at unstable-2018-02-20
Date: Sat, 17 Feb 2018 17:38:16 +0000
Message-ID: <35039.rc168927813@nixpkgs.nixlore.dev>
In-Reply-To: <35039.rc168922235@nixpkgs.nixlore.dev>
References: <35039@nixpkgs.nixlore.dev> <35039.rc168922235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35039#discussion_r168927813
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

sure, i did it for squashfuse, but i wont do that for z88dk for the moment (i can't contribute all project with fixes, and i need to use more z88dk to do so). I think "Release early, release often" was a good principle . I spent two day on this , i think future contributor would prefer modify existing not perfect derivation than start from scratch. Btw i've 6 open PR for nix, so i see the quality required is very high for new derivation.
