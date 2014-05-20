From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build pygobject3 with python34
Date: Tue, 20 May 2014 11:18:09 +0000
Message-ID: <2704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2704
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the last python34 fix by @vcunat , at commit e47039198 .

While building python3Packages.pygobject3 I get multiple errors like this:
```
libtool: install: /nix/store/xdswdgz11w9lm9n9bzb6spl7dj45s2x2-coreutils-8.21/bin/install -c .libs/libpyglib-gi-2.0-python3.lai /nix/store/44sazm91x6w42pqmdkk21x0x0930pxna-pygobject-3.10.2/lib/libpyglib-gi-2.0-python3.la
libtool: finish: PATH="/nix/store/b3x0y9k16rrfjgp1p2db185k1lm3vkiq-python3-3.4.0/bin:/nix/store/4zs7pzlnzfg78qvxszlvsbqngl5ykk80-pkg-config-0.23/bin:/nix/store/8rqszz306pvjm5bbjnwb90s0v80sq5b9-glib-2.40.0/bin:/nix/store/bz4xzbrlrghgp5gvcibjhsxbmk0l3dvc-pcre-8.34/bin:/nix/store/7rvaiqb4lxircg68js4vb7sfm4hd0yim-gobject-introspection-1.40.0/bin:/nix/store/5v1mz6cmqm2j9q50vavkalfp2v8ysk2w-cairo-1.12.16/bin:/nix/store/93xm18lf3jbqmnz74wwd5caq975x4y63-freetype-2.4.12/bin:/nix/store/79zbw7fwnm03k71wyx8109yh3kj8czc0-fontconfig-2.10.2/bin:/nix/store/xslf7smja722ymg996wjc5jgm6v2blka-expat-2.1.0/bin:/nix/store/bhpnszas88r1zm4d4wkrmzrcdxynvlr0-libpng-1.6.10/bin:/nix/store/agf8fk4xj2aqr3jccfcypqsmvkz3smn8-gcc-wrapper-4.8.2/bin:/nix/store/xdswdgz11w9lm9n9bzb6spl7dj45s2x2-coreutils-8.21/bin:/nix/store/sls52f6fkpqfs0kj4w0k525v57zrsz9x-findutils-4.4.2/bin:/nix/store/0hm6rq2a6c69ff9hn8jqrhzxhhvkhk16-diffutils-3.3/bin:/nix/store/93wabgii15q4d74fqgcpfka1qy42igr4-gnused-4.2.2/bin:/nix/store/937i66g191shz0hwzll61vmi0zvy3gwy-gnugrep-2.14/bin:/nix/store/qlg0baw29r7fj4isc2x47c05d8q7br2j-gawk-4.1.0/bin:/nix/store/0x21z9gqd3rdhxffhxdaf1ccilaay4s4-gnutar-1.27.1/bin:/nix/store/asnkw21m4y0ihphnxi8wvw9f45f0d83k-gzip-1.6/bin:/nix/store/sfhq9l2lyk599qkbiqrdd83yhhh5k97v-bzip2-1.0.6/bin:/nix/store/nswc4q08lp6c6665a51nls7r0xk4yxhh-gnumake-3.82/bin:/nix/store/p0vd3ydvxplbpjffkpblwj5dahcmp9ri-bash-4.2-p45/bin:/nix/store/spnwpp8han7kgdw87kalyslrxhcafaqy-patch-2.7.1/bin:/nix/store/f1yaikpbxnyl9rl23p50b3rc938b6xlx-xz-5.0.5/bin:/nix/store/rp85105yvc3wijiimf19p95rb5vjfjh4-patchelf-0.8/bin:/nix/store/9fb027n5a2lf9qwpb98v77iycqq552pf-gcc-4.8.2/bin:/nix/store/xjvdpqgn2kd4rg0k30z020kxylvlbpx0-binutils-2.23.1/bin:/nix/store/pdskwizjw8ar31hql2wjnnx6g0s6xc50-glibc-2.19/bin:/nix/store/xdswdgz11w9lm9n9bzb6spl7dj45s2x2-coreutils-8.21/bin:/sbin" ldconfig -n /nix/store/44sazm91x6w42pqmdkk21x0x0930pxna-pygobject-3.10.2/lib
/tmp/nix-build-pygobject-3.10.2.drv-0/pygobject-3.10.2/libtool: line 1088: ldconfig: command not found
```
And at the end:
```
[q[pbuilding install-pygiPYTHON
 /nix/store/xdswdgz11w9lm9n9bzb6spl7dj45s2x2-coreutils-8.21/bin/mkdir -p '/nix/store/44sazm91x6w42pqmdkk21x0x0930pxna-pygobject-3.10.2/lib/python3.4/site-packages/gi'
 /nix/store/xdswdgz11w9lm9n9bzb6spl7dj45s2x2-coreutils-8.21/bin/install -c -m 644 __init__.py types.py module.py importer.py pygtkcompat.py docstring.py '/nix/store/44sazm91x6w42pqmdkk21x0x0930pxna-pygobject-3.10.2/lib/python3.4/site-packages/gi'
Traceback (most recent call last):
  File "<string>", line 2, in <module>
  File "/nix/store/b3x0y9k16rrfjgp1p2db185k1lm3vkiq-python3-3.4.0/lib/python3.4/py_compile.py", line 6, in <module>
    import importlib._bootstrap
  File "/nix/store/b3x0y9k16rrfjgp1p2db185k1lm3vkiq-python3-3.4.0/lib/python3.4/importlib/__init__.py", line 35, in <module>
    import types
  File "/tmp/nix-build-pygobject-3.10.2.drv-0/pygobject-3.10.2/gi/types.py", line 28, in <module>
    from . import _gobject
SystemError: Parent module '' not loaded, cannot perform relative import
make[3]: *** [install-pygiPYTHON] Error 1
make[3]: Leaving directory `/tmp/nix-build-pygobject-3.10.2.drv-0/pygobject-3.10.2/gi'
[q[qmake[2]: *** [install-am] Error 2
make[2]: Leaving directory `/tmp/nix-build-pygobject-3.10.2.drv-0/pygobject-3.10.2/gi'
[q[qmake[1]: *** [install-recursive] Error 1
make[1]: Leaving directory `/tmp/nix-build-pygobject-3.10.2.drv-0/pygobject-3.10.2/gi'
[q[qmake: *** [install-recursive] Error 1
[q[q[qbuilder for `/nix/store/b888z83b889pj2j1kadpng2pzyvvhx5z-pygobject-3.10.2.drv' failed with exit code 2
error: build of `/nix/store/b888z83b889pj2j1kadpng2pzyvvhx5z-pygobject-3.10.2.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2704
