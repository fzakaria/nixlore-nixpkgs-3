From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python lxml fails to build: ZIP does not support timestamps before 1980
Date: Tue, 24 Sep 2019 19:30:24 +0000
Message-ID: <69374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69374
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

As of commit 6be720b3a756662bb31adfdc1948553a02057c16 Python's module lxml fails to build with "_ZIP does not support timestamps before 1980_", Nix 2.3 running on Debian.

**To Reproduce**
```
$ nix-build ../nixpkgs -A python37Packages.lxml
```
Output (I wonder what does "eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee" mean):
```
these derivations will be built:
  /nix/store/3q40n5gay9gz3nn8l7jdxc78vv5r9mpw-python3.7-lxml-4.3.3.drv
building '/nix/store/3q40n5gay9gz3nn8l7jdxc78vv5r9mpw-python3.7-lxml-4.3.3.drv'...
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
/nix/store/3p77gdf3p0zjppizh27kimqwab6d6ckn-stdenv-linux/setup: line 822: /build/env-vars: No such file or directory
unpacking sources
/nix/store/3p77gdf3p0zjppizh27kimqwab6d6ckn-stdenv-linux/setup: line 822: /build/env-vars: No such file or directory
unpacking source archive /nix/store/ns208m7i4v21hrr6v34zi7l6mdzz12s8-lxml-4.3.3.tar.gz
source root is lxml-4.3.3
find: ‘/build/..’: No such file or directory
patching sources
/nix/store/3p77gdf3p0zjppizh27kimqwab6d6ckn-stdenv-linux/setup: line 822: /build/env-vars: No such file or directory
configuring
/nix/store/3p77gdf3p0zjppizh27kimqwab6d6ckn-stdenv-linux/setup: line 822: /build/env-vars: No such file or directory
no configure script, doing nothing
building
/nix/store/3p77gdf3p0zjppizh27kimqwab6d6ckn-stdenv-linux/setup: line 822: /build/env-vars: No such file or directory
Executing setuptoolsBuildPhase
Building lxml version 4.3.3.
Building without Cython.
Using build configuration of libxslt 1.1.33
Building against libxml2/libxslt in one of the following directories:
  /nix/store/9dp2idpvspnv91wwsx5407m7w7l489ai-libxslt-1.1.33/lib
  /nix/store/hypazwrazywnj0n0nlbfgfiqm8q38fcr-libxml2-2.9.9/lib
running bdist_wheel
running build
running build_py
creating build
creating build/lib.linux-x86_64-3.7
creating build/lib.linux-x86_64-3.7/lxml
copying src/lxml/_elementpath.py -> build/lib.linux-x86_64-3.7/lxml
copying src/lxml/doctestcompare.py -> build/lib.linux-x86_64-3.7/lxml
copying src/lxml/__init__.py -> build/lib.linux-x86_64-3.7/lxml
copying src/lxml/pyclasslookup.py -> build/lib.linux-x86_64-3.7/lxml
copying src/lxml/usedoctest.py -> build/lib.linux-x86_64-3.7/lxml
copying src/lxml/sax.py -> build/lib.linux-x86_64-3.7/lxml
copying src/lxml/cssselect.py -> build/lib.linux-x86_64-3.7/lxml
copying src/lxml/ElementInclude.py -> build/lib.linux-x86_64-3.7/lxml
copying src/lxml/builder.py -> build/lib.linux-x86_64-3.7/lxml
creating build/lib.linux-x86_64-3.7/lxml/includes
copying src/lxml/includes/__init__.py -> build/lib.linux-x86_64-3.7/lxml/includes
creating build/lib.linux-x86_64-3.7/lxml/html
copying src/lxml/html/defs.py -> build/lib.linux-x86_64-3.7/lxml/html
copying src/lxml/html/_setmixin.py -> build/lib.linux-x86_64-3.7/lxml/html
copying src/lxml/html/formfill.py -> build/lib.linux-x86_64-3.7/lxml/html
copying src/lxml/html/_diffcommand.py -> build/lib.linux-x86_64-3.7/lxml/html
copying src/lxml/html/__init__.py -> build/lib.linux-x86_64-3.7/lxml/html
copying src/lxml/html/html5parser.py -> build/lib.linux-x86_64-3.7/lxml/html
copying src/lxml/html/usedoctest.py -> build/lib.linux-x86_64-3.7/lxml/html
copying src/lxml/html/_html5builder.py -> build/lib.linux-x86_64-3.7/lxml/html
copying src/lxml/html/diff.py -> build/lib.linux-x86_64-3.7/lxml/html
copying src/lxml/html/soupparser.py -> build/lib.linux-x86_64-3.7/lxml/html
copying src/lxml/html/clean.py -> build/lib.linux-x86_64-3.7/lxml/html
copying src/lxml/html/builder.py -> build/lib.linux-x86_64-3.7/lxml/html
copying src/lxml/html/ElementSoup.py -> build/lib.linux-x86_64-3.7/lxml/html
creating build/lib.linux-x86_64-3.7/lxml/isoschematron
copying src/lxml/isoschematron/__init__.py -> build/lib.linux-x86_64-3.7/lxml/isoschematron
copying src/lxml/etree.h -> build/lib.linux-x86_64-3.7/lxml
copying src/lxml/etree_api.h -> build/lib.linux-x86_64-3.7/lxml
copying src/lxml/lxml.etree.h -> build/lib.linux-x86_64-3.7/lxml
copying src/lxml/lxml.etree_api.h -> build/lib.linux-x86_64-3.7/lxml
copying src/lxml/includes/xmlerror.pxd -> build/lib.linux-x86_64-3.7/lxml/includes
copying src/lxml/includes/xslt.pxd -> build/lib.linux-x86_64-3.7/lxml/includes
copying src/lxml/includes/uri.pxd -> build/lib.linux-x86_64-3.7/lxml/includes
copying src/lxml/includes/config.pxd -> build/lib.linux-x86_64-3.7/lxml/includes
copying src/lxml/includes/tree.pxd -> build/lib.linux-x86_64-3.7/lxml/includes
copying src/lxml/includes/etreepublic.pxd -> build/lib.linux-x86_64-3.7/lxml/includes
copying src/lxml/includes/schematron.pxd -> build/lib.linux-x86_64-3.7/lxml/includes
copying src/lxml/includes/relaxng.pxd -> build/lib.linux-x86_64-3.7/lxml/includes
copying src/lxml/includes/xpath.pxd -> build/lib.linux-x86_64-3.7/lxml/includes
copying src/lxml/includes/c14n.pxd -> build/lib.linux-x86_64-3.7/lxml/includes
copying src/lxml/includes/xmlschema.pxd -> build/lib.linux-x86_64-3.7/lxml/includes
copying src/lxml/includes/xmlparser.pxd -> build/lib.linux-x86_64-3.7/lxml/includes
copying src/lxml/includes/htmlparser.pxd -> build/lib.linux-x86_64-3.7/lxml/includes
copying src/lxml/includes/dtdvalid.pxd -> build/lib.linux-x86_64-3.7/lxml/includes
copying src/lxml/includes/xinclude.pxd -> build/lib.linux-x86_64-3.7/lxml/includes
copying src/lxml/includes/__init__.pxd -> build/lib.linux-x86_64-3.7/lxml/includes
copying src/lxml/includes/lxml-version.h -> build/lib.linux-x86_64-3.7/lxml/includes
copying src/lxml/includes/etree_defs.h -> build/lib.linux-x86_64-3.7/lxml/includes
creating build/lib.linux-x86_64-3.7/lxml/isoschematron/resources
creating build/lib.linux-x86_64-3.7/lxml/isoschematron/resources/rng
copying src/lxml/isoschematron/resources/rng/iso-schematron.rng -> build/lib.linux-x86_64-3.7/lxml/isoschematron/resources/rng
creating build/lib.linux-x86_64-3.7/lxml/isoschematron/resources/xsl
copying src/lxml/isoschematron/resources/xsl/XSD2Schtrn.xsl -> build/lib.linux-x86_64-3.7/lxml/isoschematron/resources/xsl
copying src/lxml/isoschematron/resources/xsl/RNG2Schtrn.xsl -> build/lib.linux-x86_64-3.7/lxml/isoschematron/resources/xsl
creating build/lib.linux-x86_64-3.7/lxml/isoschematron/resources/xsl/iso-schematron-xslt1
copying src/lxml/isoschematron/resources/xsl/iso-schematron-xslt1/iso_dsdl_include.xsl -> build/lib.linux-x86_64-3.7/lxml/isoschematron/resources/xsl/iso-schematron-xslt1
copying src/lxml/isoschematron/resources/xsl/iso-schematron-xslt1/iso_schematron_skeleton_for_xslt1.xsl -> build/lib.linux-x86_64-3.7/lxml/isoschematron/resources/xsl/iso-schematron-xslt1
copying src/lxml/isoschematron/resources/xsl/iso-schematron-xslt1/iso_abstract_expand.xsl -> build/lib.linux-x86_64-3.7/lxml/isoschematron/resources/xsl/iso-schematron-xslt1
copying src/lxml/isoschematron/resources/xsl/iso-schematron-xslt1/iso_svrl_for_xslt1.xsl -> build/lib.linux-x86_64-3.7/lxml/isoschematron/resources/xsl/iso-schematron-xslt1
copying src/lxml/isoschematron/resources/xsl/iso-schematron-xslt1/iso_schematron_message.xsl -> build/lib.linux-x86_64-3.7/lxml/isoschematron/resources/xsl/iso-schematron-xslt1
copying src/lxml/isoschematron/resources/xsl/iso-schematron-xslt1/readme.txt -> build/lib.linux-x86_64-3.7/lxml/isoschematron/resources/xsl/iso-schematron-xslt1
running build_ext
building 'lxml.etree' extension
creating build/temp.linux-x86_64-3.7
creating build/temp.linux-x86_64-3.7/src
creating build/temp.linux-x86_64-3.7/src/lxml
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -DCYTHON_CLINE_IN_TRACEBACK=0 -I/nix/store/h9zg6lj8wwrkjywh1vxxvm5z6av6nv3i-libxslt-1.1.33-dev/include -I/nix/store/nir3m4ss1ic28rxpwfyqjy5qlafmn4ys-libxml2-2.9.9-dev/include/libxml2 -Isrc -Isrc/lxml/includes -I/nix/store/80mjmasppa88z1pjxhsz3621424lls3n-python3-3.7.4/include/python3.7m -c src/lxml/etree.c -o build/temp.linux-x86_64-3.7/src/lxml/etree.o -w
gcc -pthread -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.2.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.28.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.1-20190112/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.2.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.28.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.1-20190112/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1d/lib build/temp.linux-x86_64-3.7/src/lxml/etree.o -L/nix/store/9dp2idpvspnv91wwsx5407m7w7l489ai-libxslt-1.1.33/lib -L/nix/store/hypazwrazywnj0n0nlbfgfiqm8q38fcr-libxml2-2.9.9/lib -L/nix/store/80mjmasppa88z1pjxhsz3621424lls3n-python3-3.7.4/lib -lxslt -lexslt -lxml2 -lrt -lz -lm -lpython3.7m -o build/lib.linux-x86_64-3.7/lxml/etree.cpython-37m-x86_64-linux-gnu.so
building 'lxml.objectify' extension
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -DCYTHON_CLINE_IN_TRACEBACK=0 -I/nix/store/h9zg6lj8wwrkjywh1vxxvm5z6av6nv3i-libxslt-1.1.33-dev/include -I/nix/store/nir3m4ss1ic28rxpwfyqjy5qlafmn4ys-libxml2-2.9.9-dev/include/libxml2 -Isrc -Isrc/lxml/includes -I/nix/store/80mjmasppa88z1pjxhsz3621424lls3n-python3-3.7.4/include/python3.7m -c src/lxml/objectify.c -o build/temp.linux-x86_64-3.7/src/lxml/objectify.o -w
gcc -pthread -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.2.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.28.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.1-20190112/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.2.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.28.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.1-20190112/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1d/lib build/temp.linux-x86_64-3.7/src/lxml/objectify.o -L/nix/store/9dp2idpvspnv91wwsx5407m7w7l489ai-libxslt-1.1.33/lib -L/nix/store/hypazwrazywnj0n0nlbfgfiqm8q38fcr-libxml2-2.9.9/lib -L/nix/store/80mjmasppa88z1pjxhsz3621424lls3n-python3-3.7.4/lib -lxslt -lexslt -lxml2 -lrt -lz -lm -lpython3.7m -o build/lib.linux-x86_64-3.7/lxml/objectify.cpython-37m-x86_64-linux-gnu.so
building 'lxml.builder' extension
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -DCYTHON_CLINE_IN_TRACEBACK=0 -I/nix/store/h9zg6lj8wwrkjywh1vxxvm5z6av6nv3i-libxslt-1.1.33-dev/include -I/nix/store/nir3m4ss1ic28rxpwfyqjy5qlafmn4ys-libxml2-2.9.9-dev/include/libxml2 -Isrc -Isrc/lxml/includes -I/nix/store/80mjmasppa88z1pjxhsz3621424lls3n-python3-3.7.4/include/python3.7m -c src/lxml/builder.c -o build/temp.linux-x86_64-3.7/src/lxml/builder.o -w
gcc -pthread -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.2.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.28.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.1-20190112/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.2.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.28.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.1-20190112/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1d/lib build/temp.linux-x86_64-3.7/src/lxml/builder.o -L/nix/store/80mjmasppa88z1pjxhsz3621424lls3n-python3-3.7.4/lib -lpython3.7m -o build/lib.linux-x86_64-3.7/lxml/builder.cpython-37m-x86_64-linux-gnu.so
building 'lxml._elementpath' extension
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -DCYTHON_CLINE_IN_TRACEBACK=0 -I/nix/store/h9zg6lj8wwrkjywh1vxxvm5z6av6nv3i-libxslt-1.1.33-dev/include -I/nix/store/nir3m4ss1ic28rxpwfyqjy5qlafmn4ys-libxml2-2.9.9-dev/include/libxml2 -Isrc -Isrc/lxml/includes -I/nix/store/80mjmasppa88z1pjxhsz3621424lls3n-python3-3.7.4/include/python3.7m -c src/lxml/_elementpath.c -o build/temp.linux-x86_64-3.7/src/lxml/_elementpath.o -w
gcc -pthread -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.2.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.28.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.1-20190112/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.2.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.28.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.1-20190112/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1d/lib build/temp.linux-x86_64-3.7/src/lxml/_elementpath.o -L/nix/store/80mjmasppa88z1pjxhsz3621424lls3n-python3-3.7.4/lib -lpython3.7m -o build/lib.linux-x86_64-3.7/lxml/_elementpath.cpython-37m-x86_64-linux-gnu.so
building 'lxml.html.diff' extension
creating build/temp.linux-x86_64-3.7/src/lxml/html
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -DCYTHON_CLINE_IN_TRACEBACK=0 -I/nix/store/h9zg6lj8wwrkjywh1vxxvm5z6av6nv3i-libxslt-1.1.33-dev/include -I/nix/store/nir3m4ss1ic28rxpwfyqjy5qlafmn4ys-libxml2-2.9.9-dev/include/libxml2 -Isrc -Isrc/lxml/includes -I/nix/store/80mjmasppa88z1pjxhsz3621424lls3n-python3-3.7.4/include/python3.7m -c src/lxml/html/diff.c -o build/temp.linux-x86_64-3.7/src/lxml/html/diff.o -w
gcc -pthread -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.2.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.28.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.1-20190112/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.2.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.28.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.1-20190112/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1d/lib build/temp.linux-x86_64-3.7/src/lxml/html/diff.o -L/nix/store/80mjmasppa88z1pjxhsz3621424lls3n-python3-3.7.4/lib -lpython3.7m -o build/lib.linux-x86_64-3.7/lxml/html/diff.cpython-37m-x86_64-linux-gnu.so
building 'lxml.html.clean' extension
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -DCYTHON_CLINE_IN_TRACEBACK=0 -I/nix/store/h9zg6lj8wwrkjywh1vxxvm5z6av6nv3i-libxslt-1.1.33-dev/include -I/nix/store/nir3m4ss1ic28rxpwfyqjy5qlafmn4ys-libxml2-2.9.9-dev/include/libxml2 -Isrc -Isrc/lxml/includes -I/nix/store/80mjmasppa88z1pjxhsz3621424lls3n-python3-3.7.4/include/python3.7m -c src/lxml/html/clean.c -o build/temp.linux-x86_64-3.7/src/lxml/html/clean.o -w
gcc -pthread -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.2.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.28.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.1-20190112/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.2.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.28.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.1-20190112/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1d/lib build/temp.linux-x86_64-3.7/src/lxml/html/clean.o -L/nix/store/80mjmasppa88z1pjxhsz3621424lls3n-python3-3.7.4/lib -lpython3.7m -o build/lib.linux-x86_64-3.7/lxml/html/clean.cpython-37m-x86_64-linux-gnu.so
building 'lxml.sax' extension
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -DCYTHON_CLINE_IN_TRACEBACK=0 -I/nix/store/h9zg6lj8wwrkjywh1vxxvm5z6av6nv3i-libxslt-1.1.33-dev/include -I/nix/store/nir3m4ss1ic28rxpwfyqjy5qlafmn4ys-libxml2-2.9.9-dev/include/libxml2 -Isrc -Isrc/lxml/includes -I/nix/store/80mjmasppa88z1pjxhsz3621424lls3n-python3-3.7.4/include/python3.7m -c src/lxml/sax.c -o build/temp.linux-x86_64-3.7/src/lxml/sax.o -w
gcc -pthread -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.2.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.28.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.1-20190112/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.2.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.28.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.1-20190112/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1d/lib build/temp.linux-x86_64-3.7/src/lxml/sax.o -L/nix/store/80mjmasppa88z1pjxhsz3621424lls3n-python3-3.7.4/lib -lpython3.7m -o build/lib.linux-x86_64-3.7/lxml/sax.cpython-37m-x86_64-linux-gnu.so
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/lxml
copying build/lib.linux-x86_64-3.7/lxml/_elementpath.py -> build/bdist.linux-x86_64/wheel/lxml
copying build/lib.linux-x86_64-3.7/lxml/doctestcompare.py -> build/bdist.linux-x86_64/wheel/lxml
copying build/lib.linux-x86_64-3.7/lxml/__init__.py -> build/bdist.linux-x86_64/wheel/lxml
copying build/lib.linux-x86_64-3.7/lxml/pyclasslookup.py -> build/bdist.linux-x86_64/wheel/lxml
copying build/lib.linux-x86_64-3.7/lxml/usedoctest.py -> build/bdist.linux-x86_64/wheel/lxml
creating build/bdist.linux-x86_64/wheel/lxml/includes
copying build/lib.linux-x86_64-3.7/lxml/includes/xmlerror.pxd -> build/bdist.linux-x86_64/wheel/lxml/includes
copying build/lib.linux-x86_64-3.7/lxml/includes/xslt.pxd -> build/bdist.linux-x86_64/wheel/lxml/includes
copying build/lib.linux-x86_64-3.7/lxml/includes/uri.pxd -> build/bdist.linux-x86_64/wheel/lxml/includes
copying build/lib.linux-x86_64-3.7/lxml/includes/config.pxd -> build/bdist.linux-x86_64/wheel/lxml/includes
copying build/lib.linux-x86_64-3.7/lxml/includes/tree.pxd -> build/bdist.linux-x86_64/wheel/lxml/includes
copying build/lib.linux-x86_64-3.7/lxml/includes/etreepublic.pxd -> build/bdist.linux-x86_64/wheel/lxml/includes
copying build/lib.linux-x86_64-3.7/lxml/includes/schematron.pxd -> build/bdist.linux-x86_64/wheel/lxml/includes
copying build/lib.linux-x86_64-3.7/lxml/includes/lxml-version.h -> build/bdist.linux-x86_64/wheel/lxml/includes
copying build/lib.linux-x86_64-3.7/lxml/includes/relaxng.pxd -> build/bdist.linux-x86_64/wheel/lxml/includes
copying build/lib.linux-x86_64-3.7/lxml/includes/xpath.pxd -> build/bdist.linux-x86_64/wheel/lxml/includes
copying build/lib.linux-x86_64-3.7/lxml/includes/__init__.py -> build/bdist.linux-x86_64/wheel/lxml/includes
copying build/lib.linux-x86_64-3.7/lxml/includes/etree_defs.h -> build/bdist.linux-x86_64/wheel/lxml/includes
copying build/lib.linux-x86_64-3.7/lxml/includes/c14n.pxd -> build/bdist.linux-x86_64/wheel/lxml/includes
copying build/lib.linux-x86_64-3.7/lxml/includes/xmlschema.pxd -> build/bdist.linux-x86_64/wheel/lxml/includes
copying build/lib.linux-x86_64-3.7/lxml/includes/xmlparser.pxd -> build/bdist.linux-x86_64/wheel/lxml/includes
copying build/lib.linux-x86_64-3.7/lxml/includes/htmlparser.pxd -> build/bdist.linux-x86_64/wheel/lxml/includes
copying build/lib.linux-x86_64-3.7/lxml/includes/dtdvalid.pxd -> build/bdist.linux-x86_64/wheel/lxml/includes
copying build/lib.linux-x86_64-3.7/lxml/includes/xinclude.pxd -> build/bdist.linux-x86_64/wheel/lxml/includes
copying build/lib.linux-x86_64-3.7/lxml/includes/__init__.pxd -> build/bdist.linux-x86_64/wheel/lxml/includes
copying build/lib.linux-x86_64-3.7/lxml/lxml.etree_api.h -> build/bdist.linux-x86_64/wheel/lxml
copying build/lib.linux-x86_64-3.7/lxml/sax.cpython-37m-x86_64-linux-gnu.so -> build/bdist.linux-x86_64/wheel/lxml
copying build/lib.linux-x86_64-3.7/lxml/sax.py -> build/bdist.linux-x86_64/wheel/lxml
copying build/lib.linux-x86_64-3.7/lxml/cssselect.py -> build/bdist.linux-x86_64/wheel/lxml
copying build/lib.linux-x86_64-3.7/lxml/_elementpath.cpython-37m-x86_64-linux-gnu.so -> build/bdist.linux-x86_64/wheel/lxml
copying build/lib.linux-x86_64-3.7/lxml/etree.cpython-37m-x86_64-linux-gnu.so -> build/bdist.linux-x86_64/wheel/lxml
creating build/bdist.linux-x86_64/wheel/lxml/isoschematron
copying build/lib.linux-x86_64-3.7/lxml/isoschematron/__init__.py -> build/bdist.linux-x86_64/wheel/lxml/isoschematron
creating build/bdist.linux-x86_64/wheel/lxml/isoschematron/resources
creating build/bdist.linux-x86_64/wheel/lxml/isoschematron/resources/xsl
copying build/lib.linux-x86_64-3.7/lxml/isoschematron/resources/xsl/XSD2Schtrn.xsl -> build/bdist.linux-x86_64/wheel/lxml/isoschematron/resources/xsl
copying build/lib.linux-x86_64-3.7/lxml/isoschematron/resources/xsl/RNG2Schtrn.xsl -> build/bdist.linux-x86_64/wheel/lxml/isoschematron/resources/xsl
creating build/bdist.linux-x86_64/wheel/lxml/isoschematron/resources/xsl/iso-schematron-xslt1
copying build/lib.linux-x86_64-3.7/lxml/isoschematron/resources/xsl/iso-schematron-xslt1/iso_dsdl_include.xsl -> build/bdist.linux-x86_64/wheel/lxml/isoschematron/resources/xsl/iso-schematron-xslt1
copying build/lib.linux-x86_64-3.7/lxml/isoschematron/resources/xsl/iso-schematron-xslt1/readme.txt -> build/bdist.linux-x86_64/wheel/lxml/isoschematron/resources/xsl/iso-schematron-xslt1
copying build/lib.linux-x86_64-3.7/lxml/isoschematron/resources/xsl/iso-schematron-xslt1/iso_schematron_skeleton_for_xslt1.xsl -> build/bdist.linux-x86_64/wheel/lxml/isoschematron/resources/xsl/iso-schematron-xslt1
copying build/lib.linux-x86_64-3.7/lxml/isoschematron/resources/xsl/iso-schematron-xslt1/iso_abstract_expand.xsl -> build/bdist.linux-x86_64/wheel/lxml/isoschematron/resources/xsl/iso-schematron-xslt1
copying build/lib.linux-x86_64-3.7/lxml/isoschematron/resources/xsl/iso-schematron-xslt1/iso_svrl_for_xslt1.xsl -> build/bdist.linux-x86_64/wheel/lxml/isoschematron/resources/xsl/iso-schematron-xslt1
copying build/lib.linux-x86_64-3.7/lxml/isoschematron/resources/xsl/iso-schematron-xslt1/iso_schematron_message.xsl -> build/bdist.linux-x86_64/wheel/lxml/isoschematron/resources/xsl/iso-schematron-xslt1
creating build/bdist.linux-x86_64/wheel/lxml/isoschematron/resources/rng
copying build/lib.linux-x86_64-3.7/lxml/isoschematron/resources/rng/iso-schematron.rng -> build/bdist.linux-x86_64/wheel/lxml/isoschematron/resources/rng
copying build/lib.linux-x86_64-3.7/lxml/etree.h -> build/bdist.linux-x86_64/wheel/lxml
copying build/lib.linux-x86_64-3.7/lxml/builder.cpython-37m-x86_64-linux-gnu.so -> build/bdist.linux-x86_64/wheel/lxml
copying build/lib.linux-x86_64-3.7/lxml/ElementInclude.py -> build/bdist.linux-x86_64/wheel/lxml
copying build/lib.linux-x86_64-3.7/lxml/lxml.etree.h -> build/bdist.linux-x86_64/wheel/lxml
copying build/lib.linux-x86_64-3.7/lxml/etree_api.h -> build/bdist.linux-x86_64/wheel/lxml
copying build/lib.linux-x86_64-3.7/lxml/builder.py -> build/bdist.linux-x86_64/wheel/lxml
copying build/lib.linux-x86_64-3.7/lxml/objectify.cpython-37m-x86_64-linux-gnu.so -> build/bdist.linux-x86_64/wheel/lxml
creating build/bdist.linux-x86_64/wheel/lxml/html
copying build/lib.linux-x86_64-3.7/lxml/html/defs.py -> build/bdist.linux-x86_64/wheel/lxml/html
copying build/lib.linux-x86_64-3.7/lxml/html/_setmixin.py -> build/bdist.linux-x86_64/wheel/lxml/html
copying build/lib.linux-x86_64-3.7/lxml/html/formfill.py -> build/bdist.linux-x86_64/wheel/lxml/html
copying build/lib.linux-x86_64-3.7/lxml/html/_diffcommand.py -> build/bdist.linux-x86_64/wheel/lxml/html
copying build/lib.linux-x86_64-3.7/lxml/html/__init__.py -> build/bdist.linux-x86_64/wheel/lxml/html
copying build/lib.linux-x86_64-3.7/lxml/html/html5parser.py -> build/bdist.linux-x86_64/wheel/lxml/html
copying build/lib.linux-x86_64-3.7/lxml/html/clean.cpython-37m-x86_64-linux-gnu.so -> build/bdist.linux-x86_64/wheel/lxml/html
copying build/lib.linux-x86_64-3.7/lxml/html/usedoctest.py -> build/bdist.linux-x86_64/wheel/lxml/html
copying build/lib.linux-x86_64-3.7/lxml/html/_html5builder.py -> build/bdist.linux-x86_64/wheel/lxml/html
copying build/lib.linux-x86_64-3.7/lxml/html/diff.py -> build/bdist.linux-x86_64/wheel/lxml/html
copying build/lib.linux-x86_64-3.7/lxml/html/soupparser.py -> build/bdist.linux-x86_64/wheel/lxml/html
copying build/lib.linux-x86_64-3.7/lxml/html/diff.cpython-37m-x86_64-linux-gnu.so -> build/bdist.linux-x86_64/wheel/lxml/html
copying build/lib.linux-x86_64-3.7/lxml/html/clean.py -> build/bdist.linux-x86_64/wheel/lxml/html
copying build/lib.linux-x86_64-3.7/lxml/html/builder.py -> build/bdist.linux-x86_64/wheel/lxml/html
copying build/lib.linux-x86_64-3.7/lxml/html/ElementSoup.py -> build/bdist.linux-x86_64/wheel/lxml/html
running install_egg_info
running egg_info
writing src/lxml.egg-info/PKG-INFO
writing dependency_links to src/lxml.egg-info/dependency_links.txt
writing requirements to src/lxml.egg-info/requires.txt
writing top-level names to src/lxml.egg-info/top_level.txt
reading manifest file 'src/lxml.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'src/lxml.egg-info/SOURCES.txt'
Copying src/lxml.egg-info to build/bdist.linux-x86_64/wheel/lxml-4.3.3-py3.7.egg-info
running install_scripts
adding license file "LICENSES.txt" (matched pattern "LICEN[CS]E*")
creating build/bdist.linux-x86_64/wheel/lxml-4.3.3.dist-info/WHEEL
creating 'dist/lxml-4.3.3-cp37-cp37m-linux_x86_64.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
Traceback (most recent call last):
  File "nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 239, in <module>
    **setup_extra_options()
  File "/nix/store/3kxj9aaq5mx205gx64l91mzzwikd457d-python3.7-setuptools-41.2.0/lib/python3.7/site-packages/setuptools-41.2.0-py3.7.egg/setuptools/__init__.py", line 145, in setup
  File "/nix/store/80mjmasppa88z1pjxhsz3621424lls3n-python3-3.7.4/lib/python3.7/distutils/core.py", line 148, in setup
    dist.run_commands()
  File "/nix/store/80mjmasppa88z1pjxhsz3621424lls3n-python3-3.7.4/lib/python3.7/distutils/dist.py", line 966, in run_commands
    self.run_command(cmd)
  File "/nix/store/80mjmasppa88z1pjxhsz3621424lls3n-python3-3.7.4/lib/python3.7/distutils/dist.py", line 985, in run_command
    cmd_obj.run()
  File "/nix/store/vv92y0wm05cgfg5qjwxd553s8zgzjw2d-python3.7-wheel-0.33.6/lib/python3.7/site-packages/wheel/bdist_wheel.py", line 254, in run
    wf.write_files(archive_root)
  File "/nix/store/vv92y0wm05cgfg5qjwxd553s8zgzjw2d-python3.7-wheel-0.33.6/lib/python3.7/site-packages/wheel/wheelfile.py", line 124, in write_files
    self.write(path, arcname)
  File "/nix/store/vv92y0wm05cgfg5qjwxd553s8zgzjw2d-python3.7-wheel-0.33.6/lib/python3.7/site-packages/wheel/wheelfile.py", line 135, in write
    zinfo = ZipInfo(arcname or filename, date_time=get_zipinfo_datetime(st.st_mtime))
  File "/nix/store/80mjmasppa88z1pjxhsz3621424lls3n-python3-3.7.4/lib/python3.7/zipfile.py", line 357, in __init__
    raise ValueError('ZIP does not support timestamps before 1980')
ValueError: ZIP does not support timestamps before 1980
builder for '/nix/store/3q40n5gay9gz3nn8l7jdxc78vv5r9mpw-python3.7-lxml-4.3.3.drv' failed with exit code 1
error: build of '/nix/store/3q40n5gay9gz3nn8l7jdxc78vv5r9mpw-python3.7-lxml-4.3.3.drv' failed
```
This makes no difference:
```diff
--- a/pkgs/development/python-modules/lxml/default.nix
+++ b/pkgs/development/python-modules/lxml/default.nix
@@ -1,4 +1,5 @@
 { stdenv
+, ensureNewerSourcesForZipFilesHook
 , buildPythonPackage
 , fetchPypi
 , libxml2
@@ -14,7 +15,7 @@ buildPythonPackage rec {
     sha256 = "4a03dd682f8e35a10234904e0b9508d705ff98cf962c5851ed052e9340df3d90";
   };
 
-  nativeBuildInputs = [ libxml2.dev libxslt.dev ];
+  nativeBuildInputs = [ libxml2.dev libxslt.dev ensureNewerSourcesForZipFilesHook ];
   propagatedBuildInputs = [ libxml2 libxslt ];
 
   hardeningDisable = stdenv.lib.optional stdenv.isDarwin "format";
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69374
