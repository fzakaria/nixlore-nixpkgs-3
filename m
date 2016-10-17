From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python: add C++ compiler support for distutils
Date: Mon, 17 Oct 2016 17:38:56 +0000
Message-ID: <19585.rc83694949@nixpkgs.nixlore.dev>
In-Reply-To: <19585.patch.095095c479c9@nixpkgs.nixlore.dev>
References: <19585@nixpkgs.nixlore.dev> <19585.patch.095095c479c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19585#discussion_r83694949
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/python-2.7-distutils-C++.patch b/pkgs/development/interpreters/python/cpython/2.7/python-2.7-distutils-C++.patch
> @@ -0,0 +1,260 @@
> [...]
> +-                            'CCSHARED', 'LDSHARED', 'SO', 'AR',
> +-                            'ARFLAGS')
> ++        (cc, cxx, ccshared, ldshared, ldcxxshared, so_ext, ar, ar_flags) = \
> ++            get_config_vars('CC', 'CXX', 'CCSHARED', 'LDSHARED', 'LDCXXSHARED',
> ++                            'SO', 'AR', 'ARFLAGS')
> ++
> ++        cflags = ''
> ++        cxxflags = ''

I don't understand this part very well. The hunk of the original patch that I removed, namely:

```
--- Makefile.pre.in
+++ Makefile.pre.in
@@ -455,7 +455,7 @@
        *\ -s*|s*) quiet="-q";; \
        *) quiet="";; \
    esac; \
-   $(RUNSHARED) CC='$(CC)' LDSHARED='$(BLDSHARED)' OPT='$(OPT)' \
+   $(RUNSHARED) CC='$(CC)' LDSHARED='$(BLDSHARED)' CFLAGS='$(CFLAGS)' \
        $(PYTHON_FOR_BUILD) $(srcdir)/setup.py $$quiet build

 # Build the platform-specific modules
```

seems to set CFLAGS in these config vars, however this chunk seems to make it so that the CFLAGS value from the makefile is ignored. So this looks like an inconsistency in original patch.

Perhaps a gentoo bug https://bugs.gentoo.org/show_bug.cgi?id=548776 needs to be tried out.
