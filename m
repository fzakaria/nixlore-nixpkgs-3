From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to customize modules available to virtualenv
Date: Tue, 21 Oct 2014 11:54:40 +0000
Message-ID: <66.c59916127@nixpkgs.nixlore.dev>
In-Reply-To: <66@nixpkgs.nixlore.dev>
References: <66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66#issuecomment-59916127
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me on latest master:

```
[nix-shell:~/dev]$ virtualenv test
New python executable in test/bin/python2.7
Also creating executable in test/bin/python
Installing setuptools, pip...done.

[nix-shell:~/dev]$ cd test

[nix-shell:~/dev/test]$ . bin/activate
(test)

[nix-shell:~/dev/test]$ python -c "import setuptools; print(setuptools.__file__)"                                                                                                                                                            
/home/ielectric/dev/test/lib/python2.7/site-packages/setuptools/__init__.pyc

(test)
[nix-shell:~/dev/test]$ ls lib/python2.7/site-packages/
easy_install.py  easy_install.pyc  _markerlib  pip  pip-1.5.6.dist-info  pkg_resources.py  pkg_resources.pyc  readline.so  setuptools  setuptools-3.6.dist-info

(test)
[nix-shell:~/dev/test]$ pip install -U setuptools
Downloading/unpacking setuptools from https://pypi.python.org/packages/3.4/s/setuptools/setuptools-7.0-py2.py3-none-any.whl#md5=918e7e5ea108507e1ffbbdfccc3496b1
  Downloading setuptools-7.0-py2.py3-none-any.whl (534kB): 534kB downloaded
Installing collected packages: setuptools
  Found existing installation: setuptools 3.6
    Uninstalling setuptools:
      Successfully uninstalled setuptools
Successfully installed setuptools
Cleaning up...

(test)
[nix-shell:~/dev/test]$ ls lib/python2.7/site-packages/
easy_install.py  easy_install.pyc  _markerlib  pip  pip-1.5.6.dist-info  pkg_resources.py  pkg_resources.pyc  readline.so  setuptools  setuptools-7.0.dist-info
```
