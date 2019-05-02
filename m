From: "nixbitcoin" <nixbitcoin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Test suite stuck on Python 2.7
Date: Thu, 02 May 2019 17:55:17 +0000
Message-ID: <60786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60786
X-GitHub-Login: nixbitcoin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I execute nix-shell with substitute = false my build gets stuck with

```
  /nix/store/y4m2g6ijsj2ksk5r577bbys6p9q12mhz-python2.7-rednose-1.3.0.drv
  /nix/store/hmd2kczjdnv3zcs1i9cvxc9h9idxf63v-python2.7-sure-1.4.11.drv
  /nix/store/hbj2gpghmj4q74x9awiyis0qhmhg7bd0-python2.7-httpretty-0.9.6.drv
  /nix/store/xymc9nbbyrs5830p750bqh4nrisy9zkh-python2.7-boto-2.49.0.drv
  /nix/store/crgiak43vm8hv4f2akl68f69dz3h12zs-nixops-1.7.drv
building '/nix/store/y4m2g6ijsj2ksk5r577bbys6p9q12mhz-python2.7-rednose-1.3.0.drv'...
unpacking sources
unpacking source archive /nix/store/6hyvkhlg52hkf59wjabpkvx9y9hs4rv0-rednose-1.3.0.tar.gz
source root is rednose-1.3.0
setting SOURCE_DATE_EPOCH to timestamp 1518372478 of file rednose-1.3.0/setup.cfg
patching sources
configuring
building
running bdist_wheel
running build
running build_py
creating build
creating build/lib
copying rednose.py -> build/lib
creating build/lib/test_files
copying test_files/encoding_test.py -> build/lib/test_files
copying test_files/encoding_test_with_literals.py -> build/lib/test_files
copying test_files/new_tests.py -> build/lib/test_files
copying test_files/sample_test.py -> build/lib/test_files
copying test_files/__init__.py -> build/lib/test_files
copying test_files/class_test_failure.py -> build/lib/test_files
copying test_files/basic_test_suite.py -> build/lib/test_files
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/test_files
copying build/lib/test_files/encoding_test.py -> build/bdist.linux-x86_64/wheel/test_files
copying build/lib/test_files/encoding_test_with_literals.py -> build/bdist.linux-x86_64/wheel/test_files
copying build/lib/test_files/new_tests.py -> build/bdist.linux-x86_64/wheel/test_files
copying build/lib/test_files/sample_test.py -> build/bdist.linux-x86_64/wheel/test_files
copying build/lib/test_files/__init__.py -> build/bdist.linux-x86_64/wheel/test_files
copying build/lib/test_files/class_test_failure.py -> build/bdist.linux-x86_64/wheel/test_files
copying build/lib/test_files/basic_test_suite.py -> build/bdist.linux-x86_64/wheel/test_files
copying build/lib/rednose.py -> build/bdist.linux-x86_64/wheel
running install_egg_info
running egg_info
writing requirements to rednose.egg-info/requires.txt
writing rednose.egg-info/PKG-INFO
writing top-level names to rednose.egg-info/top_level.txt
writing dependency_links to rednose.egg-info/dependency_links.txt
writing entry points to rednose.egg-info/entry_points.txt
reading manifest file 'rednose.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'rednose.egg-info/SOURCES.txt'
Copying rednose.egg-info to build/bdist.linux-x86_64/wheel/rednose-1.3.0-py2.7.egg-info
running install_scripts
adding license file "LICENCE" (matched pattern "LICEN[CS]E*")
creating build/bdist.linux-x86_64/wheel/rednose-1.3.0.dist-info/WHEEL
creating 'dist/rednose-1.3.0-py2-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'rednose.py'
adding 'test_files/__init__.py'
adding 'test_files/basic_test_suite.py'
adding 'test_files/class_test_failure.py'
adding 'test_files/encoding_test.py'
adding 'test_files/encoding_test_with_literals.py'
adding 'test_files/new_tests.py'
adding 'test_files/sample_test.py'
adding 'rednose-1.3.0.dist-info/LICENCE'
adding 'rednose-1.3.0.dist-info/METADATA'
adding 'rednose-1.3.0.dist-info/WHEEL'
adding 'rednose-1.3.0.dist-info/entry_points.txt'
adding 'rednose-1.3.0.dist-info/top_level.txt'
adding 'rednose-1.3.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
installing
/tmp/nix-build-python2.7-rednose-1.3.0.drv-0/rednose-1.3.0/dist /tmp/nix-build-python2.7-rednose-1.3.0.drv-0/rednose-1.3.0
DEPRECATION: Python 2.7 will reach the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 won't be maintained after that date. A future version of pip will drop support for Python 2.7.
Processing ./rednose-1.3.0-py2-none-any.whl
Requirement already satisfied: colorama in /nix/store/shg34yn258gvj9a48wq6mik0c6wb0w4c-python2.7-colorama-0.4.1/lib/python2.7/site-packages (from rednose==1.3.0) (0.4.1)
Requirement already satisfied: setuptools in /nix/store/2ppay0kldqxl81sx8z9ficbmxhidzrlx-python2.7-bootstrapped-pip-19.0.3/lib/python2.7/site-packages (from rednose==1.3.0) (40.8.0)
Requirement already satisfied: termstyle>=0.1.7 in /nix/store/sidniw3dwrdmp6cvkskm6yqwxgnzcdqs-python2.7-termstyle-0.1.11/lib/python2.7/site-packages (from rednose==1.3.0) (0.1.11)
Installing collected packages: rednose
Successfully installed rednose-1.3.0
/tmp/nix-build-python2.7-rednose-1.3.0.drv-0/rednose-1.3.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yc3plb08c4sf7k5l0qc4l59vv1jcljw9-python2.7-rednose-1.3.0
strip is /nix/store/0y7jmqnj48ikjh37n3dl9kqw9hnn68nq-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yc3plb08c4sf7k5l0qc4l59vv1jcljw9-python2.7-rednose-1.3.0/lib
patching script interpreter paths in /nix/store/yc3plb08c4sf7k5l0qc4l59vv1jcljw9-python2.7-rednose-1.3.0
checking for references to /tmp/nix-build-python2.7-rednose-1.3.0.drv-0/ in /nix/store/yc3plb08c4sf7k5l0qc4l59vv1jcljw9-python2.7-rednose-1.3.0...
running install tests
running test
running egg_info
writing requirements to rednose.egg-info/requires.txt
writing rednose.egg-info/PKG-INFO
writing top-level names to rednose.egg-info/top_level.txt
writing dependency_links to rednose.egg-info/dependency_links.txt
writing entry points to rednose.egg-info/entry_points.txt
reading manifest file 'rednose.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'rednose.egg-info/SOURCES.txt'
running build_ext
test_colored_result (test_files.new_tests.TestRedNose) ... ok
test_colored_result (test_files.new_tests.TestRedNoseEncoding) ... ok
test_colored_result (test_files.new_tests.TestRedNoseEncodingWithLiterals) ... ok
test_colored_result (test_files.new_tests.TestRedNoseSampleTests) ... ok
test_colored_result (test_files.new_tests.TestRedNoseSkipInClass) ... oh noes, it's gonna blow!
ok
test_colored_result (test_files.new_tests.TestRedNoseWithId) ... ok

----------------------------------------------------------------------
Ran 6 tests in 0.114s

OK
```

I suspect this is because the test suite gets stuck on systems other than just Darwin. https://github.com/NixOS/nixpkgs/blob/59b6fe36f5f5db64ab48288e258c282efa73c094/pkgs/development/python-modules/rednose/default.nix

Would it be a solution to disable the test suite entirely?

### Steps to reproduce

1. Clone nix-bitcoin repo @ https://github.com/fort-nix/nix-bitcoin.git
2. Add substitute = false to your nix.conf
3. Run nix-shell to build from source

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.0-9-amd64, Debian GNU/Linux, 9 (stretch)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixpkgs-19.09pre177683.5d09420337f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Occured during testing of fort-nix/nix-bitcoin#48

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60786
