From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `buildPythonPackage` does not seem to propagate inputs passed via directory
Date: Mon, 23 Mar 2015 18:44:24 +0000
Message-ID: <6955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6955
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The summary of this is that I have a package `foo`, which builds, and a package `bar` which _depends on_ `foo`, and does _not_ build.

I have the following directory structure:
```
├── bar
│   ├── default.nix
│   ├── setup.py
│   └── src
│       └── bar
│           ├── bar.py
│           └── __init__.py
└── foo
    ├── default.nix
    ├── setup.py
    └── src
        └── foo
            ├── foo.py
            └── __init__.py
```
The `foo/default.nix` looks like:
``` nix
with import <nixpkgs> {};

buildPythonPackage {
  name = "foo";
  version = "0.0.1";
  src = ./.;
}
```
And `foo/setup.py` looks like:
``` python
import setuptools

setuptools.setup(
    name='foo',
    version='0.0.1',
    package_dir={'': 'src'},
    packages=setuptools.find_packages('src'),
    provides=setuptools.find_packages('src'),
)
```
While `bar/default.nix` looks like:
``` nix
with import <nixpkgs> {};

buildPythonPackage {
  name = "bar";
  version = "0.0.1";
  buildInputs = [ ../foo ];
  src = ./.;
}
```
And `bar/setup.py` looks like:
``` python
import setuptools

setuptools.setup(
    name='bar',
    version='0.0.1',
    package_dir={'': 'src'},
    packages=setuptools.find_packages('src'),
    provides=setuptools.find_packages('src'),
    install_requires=['foo']
)
```
Now, if I do a `nix-shell --pure` in the `foo` directory, it builds correctly, and I can call functions in the `foo` package:
```
foo> nix-shell --pure
running develop
running egg_info
creating src/foo.egg-info
writing src/foo.egg-info/PKG-INFO
writing top-level names to src/foo.egg-info/top_level.txt
writing dependency_links to src/foo.egg-info/dependency_links.txt
writing manifest file 'src/foo.egg-info/SOURCES.txt'
reading manifest file 'src/foo.egg-info/SOURCES.txt'
writing manifest file 'src/foo.egg-info/SOURCES.txt'
running build_ext
Creating /tmp/240a1bd3fc2538e4a5a3505f25aa4c4e-python2.7-foo/lib/python2.7/site-packages/foo.egg-link (link to src)
foo 0.0.1 is already the active version in easy-install.pth

Installed /home/anelson/workspace/nix/pythonstuff/foo/src
Processing dependencies for foo==0.0.1
Finished processing dependencies for foo==0.0.1

[nix-shell:~/workspace/nix/pythonstuff/foo]$ echo $PYTHONPATH
/tmp/240a1bd3fc2538e4a5a3505f25aa4c4e-python2.7-foo/lib/python2.7/site-packages:/nix/store/lcwiwv7jkyslj6aydv5gczw0xg7xcp7r-python2.7-setuptools-7.0/lib/python2.7/site-packages:/nix/store/bf1arcwsggzygypnxm5r2sni97cdnsvi-python2.7-distutils.cfg/lib/python2.7/site-packages:/nix/store/lxhzbj7q1969rf9164rdcjc9v76413qw-python-recursive-pth-loader-1.0/lib/python2.7/site-packages:/nix/store/mi3k70qyq1qd3cp913vnbwz7f5wbkg9a-python-2.7.9/lib/python2.7/site-packages

[nix-shell:~/workspace/nix/pythonstuff/foo]$ python
Python 2.7.9 (default, Jan 01 1970, 00:00:01) 
[GCC 4.8.4] on linux2
Type "help", "copyright", "credits" or "license" for more information.
>>> import foo.foo as f
>>> f.foo_function('bob')
hello bob
>>> 
```
So `foo` seems to build correctly and be usable. However, I _can't_ do this with `bar`:
```
bar>  nix-shell --pure
running develop
running egg_info
writing requirements to src/bar.egg-info/requires.txt
writing src/bar.egg-info/PKG-INFO
writing top-level names to src/bar.egg-info/top_level.txt
writing dependency_links to src/bar.egg-info/dependency_links.txt
reading manifest file 'src/bar.egg-info/SOURCES.txt'
writing manifest file 'src/bar.egg-info/SOURCES.txt'
running build_ext
Creating /tmp/339284cab5f970074a1fd8cbd66df518-python2.7-bar/lib/python2.7/site-packages/bar.egg-link (link to src)
bar 0.0.1 is already the active version in easy-install.pth

Installed /home/anelson/workspace/nix/pythonstuff/bar/src
Processing dependencies for bar==0.0.1
Searching for foo

Note: Bypassing https://pypi.python.org/simple/foo/ (disallowed host; see http://bit.ly/1dg9ijs for details).

Couldn't find index page for 'foo' (maybe misspelled?)
Scanning index of all packages (this may take a while)

Note: Bypassing https://pypi.python.org/simple/ (disallowed host; see http://bit.ly/1dg9ijs for details).

No local packages or download links found for foo
error: Could not find suitable distribution for Requirement.parse('foo')
```
If I remove the `install_requires=['foo']` line from `bar/setup.py`, the build succeeds, but `foo` is not in the `PYTHONPATH` and I can't use it.
```
bar>  nix-shell --pure
running develop
running egg_info
deleting src/bar.egg-info/requires.txt
writing src/bar.egg-info/PKG-INFO
writing top-level names to src/bar.egg-info/top_level.txt
writing dependency_links to src/bar.egg-info/dependency_links.txt
reading manifest file 'src/bar.egg-info/SOURCES.txt'
writing manifest file 'src/bar.egg-info/SOURCES.txt'
running build_ext
Creating /tmp/339284cab5f970074a1fd8cbd66df518-python2.7-bar/lib/python2.7/site-packages/bar.egg-link (link to src)
bar 0.0.1 is already the active version in easy-install.pth

Installed /home/anelson/workspace/nix/pythonstuff/bar/src
Processing dependencies for bar==0.0.1
Finished processing dependencies for bar==0.0.1

[nix-shell:~/workspace/nix/pythonstuff/bar]$ echo $PYTHONPATH
/tmp/339284cab5f970074a1fd8cbd66df518-python2.7-bar/lib/python2.7/site-packages:/nix/store/lcwiwv7jkyslj6aydv5gczw0xg7xcp7r-python2.7-setuptools-7.0/lib/python2.7/site-packages:/nix/store/bf1arcwsggzygypnxm5r2sni97cdnsvi-python2.7-distutils.cfg/lib/python2.7/site-packages:/nix/store/lxhzbj7q1969rf9164rdcjc9v76413qw-python-recursive-pth-loader-1.0/lib/python2.7/site-packages:/nix/store/mi3k70qyq1qd3cp913vnbwz7f5wbkg9a-python-2.7.9/lib/python2.7/site-packages

[nix-shell:~/workspace/nix/pythonstuff/bar]$ python
Python 2.7.9 (default, Jan 01 1970, 00:00:01) 
[GCC 4.8.4] on linux2
Type "help", "copyright", "credits" or "license" for more information.
>>> import foo
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
ImportError: No module named foo
>>> 
```
What do I need to do to be able to propagate the `foo` package as an input to `bar`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6955
