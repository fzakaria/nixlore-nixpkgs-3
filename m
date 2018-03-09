From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] behave: 1.2.5 -> 1.2.6
Date: Fri, 09 Mar 2018 07:46:05 +0000
Message-ID: <36359.c371738169@nixpkgs.nixlore.dev>
In-Reply-To: <36359@nixpkgs.nixlore.dev>
References: <36359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36359#issuecomment-371738169
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was this `bibtexparser` broken before? 

```console
$ nix-shell -p papis
...
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/bibtexparser
copying build/lib/bibtexparser/bwriter.py -> build/bdist.linux-x86_64/wheel/bibtexparser
copying build/lib/bibtexparser/bparser.py -> build/bdist.linux-x86_64/wheel/bibtexparser
copying build/lib/bibtexparser/bibdatabase.py -> build/bdist.linux-x86_64/wheel/bibtexparser
copying build/lib/bibtexparser/__init__.py -> build/bdist.linux-x86_64/wheel/bibtexparser
copying build/lib/bibtexparser/latexenc.py -> build/bdist.linux-x86_64/wheel/bibtexparser
copying build/lib/bibtexparser/customization.py -> build/bdist.linux-x86_64/wheel/bibtexparser
copying build/lib/bibtexparser/bibtexexpression.py -> build/bdist.linux-x86_64/wheel/bibtexparser
running install_egg_info
running egg_info
writing bibtexparser.egg-info/PKG-INFO
writing dependency_links to bibtexparser.egg-info/dependency_links.txt
writing requirements to bibtexparser.egg-info/requires.txt
writing top-level names to bibtexparser.egg-info/top_level.txt
reading manifest file 'bibtexparser.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching '*.md'
writing manifest file 'bibtexparser.egg-info/SOURCES.txt'
Copying bibtexparser.egg-info to build/bdist.linux-x86_64/wheel/bibtexparser-1.0.1-py3.6.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/bibtexparser-1.0.1.dist-info/WHEEL
creating '/build/bibtexparser-1.0.1/dist/bibtexparser-1.0.1-py3-none-any.whl' and adding '.' to it
adding 'bibtexparser/__init__.py'
adding 'bibtexparser/bibdatabase.py'
adding 'bibtexparser/bibtexexpression.py'
adding 'bibtexparser/bparser.py'
adding 'bibtexparser/bwriter.py'
adding 'bibtexparser/customization.py'
adding 'bibtexparser/latexenc.py'
adding 'bibtexparser-1.0.1.dist-info/DESCRIPTION.rst'
adding 'bibtexparser-1.0.1.dist-info/metadata.json'
adding 'bibtexparser-1.0.1.dist-info/top_level.txt'
adding 'bibtexparser-1.0.1.dist-info/WHEEL'
adding 'bibtexparser-1.0.1.dist-info/METADATA'
adding 'bibtexparser-1.0.1.dist-info/RECORD'
installing
/build/bibtexparser-1.0.1/dist /build/bibtexparser-1.0.1
Processing ./bibtexparser-1.0.1-py3-none-any.whl
Collecting pyparsing (from bibtexparser==1.0.1)
  Could not find a version that satisfies the requirement pyparsing (from bibtexparser==1.0.1) (from versions: )
No matching distribution found for pyparsing (from bibtexparser==1.0.1)
builder for '/nix/store/axil5yxwcvapd4nirvnb8bbajp8865lq-python3.6-bibtexparser-1.0.1.drv' failed with exit code 1
cannot build derivation '/nix/store/h0q3lz09kdjyc9mw8l6aj76ypb88m8gc-papis-0.5.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/h0q3lz09kdjyc9mw8l6aj76ypb88m8gc-papis-0.5.3.drv' failed
```

Looks like an easy fix given we already have pyparsing though.
