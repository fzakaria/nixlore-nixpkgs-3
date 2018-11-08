From: "marcinkuzminski" <marcinkuzminski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Issues building python dm.xmlsec.binding
Date: Thu, 08 Nov 2018 14:39:27 +0000
Message-ID: <49905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49905
X-GitHub-Login: marcinkuzminski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to add python-saml library into our project. It has a  `dm.xmlsec.binding` dependency.
I'm getting a build/compile error i don't know how to resolve.



### Steps to reproduce

Here's the python package i'm trying to use use:

```
  "lxml" = super.buildPythonPackage {
    name = "lxml-3.7.3";
    doCheck = false;

    buildInputs = [
      pkgs.libxml2
      pkgs.libxslt
      pkgs.xmlsec
    ];
    src = fetchurl {
      url = "https://files.pythonhosted.org/packages/39/e8/a8e0b1fa65dd021d48fe21464f71783655f39a41f218293c1c590d54eb82/lxml-3.7.3.tar.gz";
      sha256 = "1iv1jgkqn1hdh1xyxri6g0y1s67h01jzjkw2nhkx3rqylmw2sl5a";
    };
    meta = {
      license = [ pkgs.lib.licenses.bsdOriginal ];
    };
  };


  "dm.xmlsec.binding" = super.buildPythonPackage {
    name = "dm.xmlsec.binding-1.3.7";
    doCheck = false;
    
    buildInputs = [
      pkgs.libxml2
      pkgs.libxslt
      pkgs.xmlsec
      pkgs.openssl
    ];
        
    propagatedBuildInputs = [
      self."setuptools"
      self."lxml"
      pkgs.libxml2
      pkgs.libxslt
      pkgs.xmlsec
      pkgs.openssl      
    ];
    
    src = fetchurl {
      url = "https://files.pythonhosted.org/packages/2c/9e/7651982d50252692991acdae614af821fd6c79bc8dcd598ad71d55be8fc7/dm.xmlsec.binding-1.3.7.tar.gz";
      sha256 = "03jjjscx1pz2nc0dwiw9nia02qbz1c6f0f9zkyr8fmvys2n5jkb3";
    };
    meta = {
      license = [ pkgs.lib.licenses.bsdOriginal ];
    };
  };
```

And here's the exception i'm getting:

```
these derivations will be built:
  /nix/store/6zcjdzdwvzqghh1w7l78l7q8d6r6xqvw-python2.7-dm.xmlsec.binding-1.3.7.drv
  /nix/store/mc58b87x2l9hlyjjin684aw9if2azlxl-python2.7-isodate-0.6.0.drv
  /nix/store/p6ggcsay8zy8d7hbscg6bj6anc2v8vx1-node-dependencies-rhodecode-enterprise-2.0.0.drv
  /nix/store/pbxdgflwdlw25b96zd5s6x832n0xk6f2-python2.7-python-saml-2.4.2.drv
building '/nix/store/p6ggcsay8zy8d7hbscg6bj6anc2v8vx1-node-dependencies-rhodecode-enterprise-2.0.0.drv'...
unpacking sources
patching sources
configuring
no configure script, doing nothing
building
installing
pinpointing versions of dependencies...
patching script interpreter paths in .
No package-lock.json file found, reconstructing...
up to date in 0.087s
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zg9mmv149v5dwysx6ks16bwjfhlb1hc8-node-dependencies-rhodecode-enterprise-2.0.0
patching script interpreter paths in /nix/store/zg9mmv149v5dwysx6ks16bwjfhlb1hc8-node-dependencies-rhodecode-enterprise-2.0.0
checking for references to /tmp/nix-build-node-dependencies-rhodecode-enterprise-2.0.0.drv-0 in /nix/store/zg9mmv149v5dwysx6ks16bwjfhlb1hc8-node-dependencies-rhodecode-enterprise-2.0.0...
building '/nix/store/6zcjdzdwvzqghh1w7l78l7q8d6r6xqvw-python2.7-dm.xmlsec.binding-1.3.7.drv'...
unpacking sources
unpacking source archive /nix/store/vsfmb5ak352d6lxrgrvknawfxf3jq7i9-dm.xmlsec.binding-1.3.7.tar.gz
source root is dm.xmlsec.binding-1.3.7
setting SOURCE_DATE_EPOCH to timestamp 1533013737 of file dm.xmlsec.binding-1.3.7/setup.cfg
patching sources
configuring
building
/nix/store/fb993ma5m3y1hs95gay44j8mjjq5qlkl-python-2.7.15/lib/python2.7/distutils/dist.py:267: UserWarning: Unknown distribution option: 'test_requires'
  warnings.warn(msg)
running bdist_wheel
running build
running build_py
creating build
creating build/lib.linux-x86_64-2.7
creating build/lib.linux-x86_64-2.7/dm
copying dm/__init__.py -> build/lib.linux-x86_64-2.7/dm
creating build/lib.linux-x86_64-2.7/dm/xmlsec
copying dm/xmlsec/__init__.py -> build/lib.linux-x86_64-2.7/dm/xmlsec
creating build/lib.linux-x86_64-2.7/dm/xmlsec/binding
copying dm/xmlsec/binding/__init__.py -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding
copying dm/xmlsec/binding/tmpl.py -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding
copying dm/xmlsec/binding/tests.py -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding
running egg_info
writing requirements to dm.xmlsec.binding.egg-info/requires.txt
writing dm.xmlsec.binding.egg-info/PKG-INFO
writing namespace_packages to dm.xmlsec.binding.egg-info/namespace_packages.txt
writing top-level names to dm.xmlsec.binding.egg-info/top_level.txt
writing dependency_links to dm.xmlsec.binding.egg-info/dependency_links.txt
reading manifest file 'dm.xmlsec.binding.egg-info/SOURCES.txt'
writing manifest file 'dm.xmlsec.binding.egg-info/SOURCES.txt'
copying dm/xmlsec/binding/LICENSE.txt -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding
copying dm/xmlsec/binding/README.txt -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding
copying dm/xmlsec/binding/VERSION.txt -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding
copying dm/xmlsec/binding/tests.txt -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding
creating build/lib.linux-x86_64-2.7/dm/xmlsec/binding/resources
copying dm/xmlsec/binding/resources/deskey.bin -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding/resources
copying dm/xmlsec/binding/resources/encrypt-element-tmpl.xml -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding/resources
copying dm/xmlsec/binding/resources/encrypt1-res.xml -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding/resources
copying dm/xmlsec/binding/resources/encrypt1-tmpl.xml -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding/resources
copying dm/xmlsec/binding/resources/encrypt2-doc.xml -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding/resources
copying dm/xmlsec/binding/resources/encrypt2-res.xml -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding/resources
copying dm/xmlsec/binding/resources/encrypt3-doc.xml -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding/resources
copying dm/xmlsec/binding/resources/encrypt3-res.xml -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding/resources
copying dm/xmlsec/binding/resources/rootcert.pem -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding/resources
copying dm/xmlsec/binding/resources/rsacert.pem -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding/resources
copying dm/xmlsec/binding/resources/rsakey.pem -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding/resources
copying dm/xmlsec/binding/resources/rsapub.pem -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding/resources
copying dm/xmlsec/binding/resources/sign1-res.xml -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding/resources
copying dm/xmlsec/binding/resources/sign1-tmpl.xml -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding/resources
copying dm/xmlsec/binding/resources/sign2-doc.xml -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding/resources
copying dm/xmlsec/binding/resources/sign2-res.xml -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding/resources
copying dm/xmlsec/binding/resources/sign3-doc.xml -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding/resources
copying dm/xmlsec/binding/resources/sign3-res.xml -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding/resources
copying dm/xmlsec/binding/resources/verify4-bad-res.xml -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding/resources
copying dm/xmlsec/binding/resources/verify4-bad-tmpl.xml -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding/resources
copying dm/xmlsec/binding/resources/verify4-res.xml -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding/resources
copying dm/xmlsec/binding/resources/verify4-tmpl.xml -> build/lib.linux-x86_64-2.7/dm/xmlsec/binding/resources
running build_ext
building 'dm.xmlsec.binding._xmlsec' extension
creating build/temp.linux-x86_64-2.7
creating build/temp.linux-x86_64-2.7/src
gcc -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -D__XMLSEC_FUNCTION__=__func__ -DXMLSEC_NO_SIZE_T=1 -DXMLSEC_NO_GOST=1 -DXMLSEC_NO_GOST2012=1 -DXMLSEC_DL_LIBLTDL=1 -DXMLSEC_CRYPTO_OPENSSL=1 -I/nix/store/lzgix7wcfadj0ign8ycvyrln2m5xb6ic-python2.7-lxml-3.7.3/lib/python2.7/site-packages/lxml -I/nix/store/lzgix7wcfadj0ign8ycvyrln2m5xb6ic-python2.7-lxml-3.7.3/lib/python2.7/site-packages/lxml/includes -Isrc -I/nix/store/s9gimgx6aqkj4y4hah0b9ggvyc4iabhr-libxml2-2.9.7-dev/include/libxml2 -I/nix/store/0dadsc3321cfzyp0pw2f3h8x9am6klxr-xmlsec-1.2.25-dev/include/xmlsec1 -I/nix/store/r99d846niixg707lrf9s7wah8nd3jj0s-libxslt-1.1.32-dev/include -I/nix/store/5hh57vk7w9y9z76mma3ql190b01zg9hc-openssl-1.0.2p-dev/include -I/nix/store/fb993ma5m3y1hs95gay44j8mjjq5qlkl-python-2.7.15/include/python2.7 -c src/_xmlsec.c -o build/temp.linux-x86_64-2.7/src/_xmlsec.o
src/_xmlsec.c:584:10: fatal error: etree_api.h: No such file or directory
 #include "etree_api.h"
          ^~~~~~~~~~~~~
compilation terminated.
error: command 'gcc' failed with exit status 1

```

IN addition when playing with lxml library, i'm seeing that this file is actually copied.

```
...
copying src/lxml/lxml.etree_api.h -> build/lib.linux-x86_64-2.7/lxml
...
copying build/lib.linux-x86_64-2.7/lxml/lxml.etree_api.h -> build/bdist.linux-x86_64/wheel/lxml
...

```


Any ideas what is missing in this setup?


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-36-generic, Ubuntu, 18.04.1 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(ubuntu): `"nixpkgs-18.03.133361.21b7f59ae12"`
 - nixpkgs: `/home/ubuntu/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49905
