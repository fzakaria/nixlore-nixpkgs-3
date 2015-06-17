From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expose librhash
Date: Wed, 17 Jun 2015 09:55:17 +0000
Message-ID: <8366.c112741961@nixpkgs.nixlore.dev>
In-Reply-To: <8366@nixpkgs.nixlore.dev>
References: <8366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8366#issuecomment-112741961
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like bugs in the Makefile:

``` make
lib-shared: $(SONAME)
libs-all: lib-static lib-shared
dist-clean: clean

install-lib-static: $(LIBRARY) install-headers
    $(INSTALL) -d $(DESTDIR)$(LIBDIR)
    $(INSTALL_DATA) $(LIBRARY) $(DESTDIR)$(LIBDIR)/
    ln -s $(SONAME) $(DESTDIR)$(LIBDIR)/$(SOLINK)

install-lib-shared: $(SONAME)
    $(INSTALL) -d $(DESTDIR)$(LIBDIR)
    $(INSTALL_SHARED) $(SONAME) $(DESTDIR)$(LIBDIR)/
```
1. install-headers should go on install-lib-shared as well.
2. the `ln -s` should go on the shared lib, not the static lib.

Should I patch the Makefile?
