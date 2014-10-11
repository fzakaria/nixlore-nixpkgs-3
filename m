From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to customize modules available to virtualenv
Date: Sat, 11 Oct 2014 11:29:38 +0000
Message-ID: <66.c58746660@nixpkgs.nixlore.dev>
In-Reply-To: <66@nixpkgs.nixlore.dev>
References: <66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66#issuecomment-58746660
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this our desired result?

```
[jascha@loshi:~]$ nix-shell -p pythonPackages.virtualenvwrapper

[nix-shell:~]$ . virtualenvwrapper.sh && mkvirtualenv test
New python executable in test/bin/python2.7
Also creating executable in test/bin/python
Installing setuptools, pip...done.

(test)[nix-shell:~]$ python -c "import setuptools; print(setuptools.__file__)"
/nix/store/iif6majhfr2g9k921zjd7lm1d1zv6lgs-python2.7-setuptools-5.8/lib/python2.7/site-packages/setuptools-5.8-py2.7.egg/setuptools/__init__.pyc

(test)[nix-shell:~]$ pip install setuptools --upgrade
Downloading/unpacking setuptools from https://pypi.python.org/packages/3.4/s/setuptools/setuptools-6.0.2-py2.py3-none-any.whl#md5=873050f7c61151f35ccd2f61708fbc39
  Downloading setuptools-6.0.2-py2.py3-none-any.whl (543kB): 543kB downloaded
Installing collected packages: setuptools
  Found existing installation: setuptools 5.8
    Not uninstalling setuptools at /nix/store/iif6majhfr2g9k921zjd7lm1d1zv6lgs-python2.7-setuptools-5.8/lib/python2.7/site-packages/setuptools-5.8-py2.7.egg, outside environment /home/jascha/.virtualenvs/test
Successfully installed setuptools
Cleaning up...

(test)[nix-shell:~]$ python -c "import setuptools; print(setuptools.__file__)"
/nix/store/iif6majhfr2g9k921zjd7lm1d1zv6lgs-python2.7-setuptools-5.8/lib/python2.7/site-packages/setuptools-5.8-py2.7.egg/setuptools/__init__.pyc
```

I find it strange that Python still uses the old setuptools and not the new one. Maybe my workflow is wrong? What's the correct way?
