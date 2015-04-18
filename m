From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: update from CRAN state at 2015-04-16T11:23:00+0100
Date: Sat, 18 Apr 2015 20:40:17 +0000
Message-ID: <7411.c94199373@nixpkgs.nixlore.dev>
In-Reply-To: <7411@nixpkgs.nixlore.dev>
References: <7411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7411#issuecomment-94199373
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks very much intentional on `gdal`'s part, but I don't know _why_. IIUC, this patch should suffice:

``` patch
diff --git a/swig/python/GNUmakefile b/swig/python/GNUmakefile
index b4d5e90..2160b83 100644
--- a/swig/python/GNUmakefile
+++ b/swig/python/GNUmakefile
@@ -67,11 +67,7 @@ egg:

 install:

-ifeq ($(PY_HAVE_SETUPTOOLS),1)
-   $(PYTHON) setup.py install 
-else
    $(PYTHON) setup.py install --prefix=$(DESTDIR)$(prefix)
-endif

    for f in $(SCRIPTS) ; do $(INSTALL) ./scripts/$$f $(DESTDIR)$(INST_BIN) ; done

```

I'm running a build right now, and will push up a commit if the issue is resolved.
