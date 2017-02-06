From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sphinx make mode fails: `SyntaxError: invalid syntax`
Date: Mon, 06 Feb 2017 19:08:22 +0000
Message-ID: <22501.c277780556@nixpkgs.nixlore.dev>
In-Reply-To: <22501@nixpkgs.nixlore.dev>
References: <22501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22501#issuecomment-277780556
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting this.

The `Makefile` that is created with `sphinx-quickstart` contains
```
# Minimal makefile for Sphinx documentation
#

# You can set these variables from the command line.
SPHINXOPTS    =
SPHINXBUILD   = sphinx-build
SPHINXPROJ    = a
SOURCEDIR     = .
BUILDDIR      = _build

# Put it first so that "make" without argument is like "make help".
help:
        @$(SPHINXBUILD) -M help "$(SOURCEDIR)" "$(BUILDDIR)" $(SPHINXOPTS) $(O)

.PHONY: help Makefile

# Catch-all target: route all unknown targets to Sphinx using the new
# "make mode" option.  $(O) is meant as a shortcut for $(SPHINXOPTS).
%: Makefile
        @$(SPHINXBUILD) -M $@ "$(SOURCEDIR)" "$(BUILDDIR)" $(SPHINXOPTS) $(O)
```

Al unknown targets are passed to `sphinx-build`, which results in a syntax error as reported by @aherrmann.

@vcunat , would you know how to refer to `sphinx-build` (`$(SPHINXBUILD)`) in such a way that the wrapper of `sphinx-build` works?
