From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pip fails to install distribute inside virtualenv
Date: Fri, 10 Oct 2014 09:24:46 +0000
Message-ID: <4452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4452
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working on a project with a fairly outdated `requirements.txt` file. So I need to install `distribute` in a specific version (0.6.32). Here is the output:
```
Downloading/unpacking distribute==0.6.32
  Downloading distribute-0.6.32.tar.gz (643kB): 643kB downloaded
  Running setup.py (path:/home/jascha/.virtualenvs/distribute-test/build/distribute/setup.py) egg_info for package distribute

Installing collected packages: distribute
  Found existing installation: distribute 0.7.3
    Uninstalling distribute:
      Successfully uninstalled distribute
  Running setup.py install for distribute
    Before install bootstrap.
    Scanning installed packages
    Setuptools installation detected at /nix/store/4llbnah80adcgsv7andsajm4dp3fr1q4-python2.7-setuptools-5.8/lib/python2.7/site-packages/setuptools-5.8-py2.7.egg
    Egg installation
    Patching...
    Renaming /nix/store/4llbnah80adcgsv7andsajm4dp3fr1q4-python2.7-setuptools-5.8/lib/python2.7/site-packages/setuptools-5.8-py2.7.egg to /nix/store/4llbnah80adcgsv7andsajm4dp3fr1q4-python2.7-setuptools-5.8/lib/python2.7/site-packages/setuptools-5.8-py2.7.egg.OLD.1412932380.74
    Traceback (most recent call last):
      File "<string>", line 1, in <module>
      File "/home/jascha/.virtualenvs/distribute-test/build/distribute/setup.py", line 136, in <module>
        _before_install()
      File "distribute_setup.py", line 371, in _before_install
        _fake_setuptools()
      File "distribute_setup.py", line 440, in _fake_setuptools
        res = _patch_egg_dir(setuptools_location)
      File "distribute_setup.py", line 231, in __no_sandbox
        return function(*args, **kw)
      File "distribute_setup.py", line 355, in _patch_egg_dir
        _rename_path(path)
      File "distribute_setup.py", line 266, in _rename_path
        os.rename(path, new_name)
    OSError: [Errno 30] Read-only file system
    Complete output from command /home/jascha/.virtualenvs/distribute-test/bin/python2.7 -c "import setuptools, tokenize;__file__='/home/jascha/.virtualenvs/distribute-test/build/distribute/setup.py';exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\r\n', '\n'), __file__, 'exec'))" install --record /tmp/pip-nu7OPy-record/install-record.txt --single-version-externally-managed --compile --install-headers /home/jascha/.virtualenvs/distribute-test/include/site/python2.7:
    Before install bootstrap.

Scanning installed packages

Setuptools installation detected at /nix/store/4llbnah80adcgsv7andsajm4dp3fr1q4-python2.7-setuptools-5.8/lib/python2.7/site-packages/setuptools-5.8-py2.7.egg

Egg installation

Patching...

Renaming /nix/store/4llbnah80adcgsv7andsajm4dp3fr1q4-python2.7-setuptools-5.8/lib/python2.7/site-packages/setuptools-5.8-py2.7.egg to /nix/store/4llbnah80adcgsv7andsajm4dp3fr1q4-python2.7-setuptools-5.8/lib/python2.7/site-packages/setuptools-5.8-py2.7.egg.OLD.1412932380.74

Traceback (most recent call last):

  File "<string>", line 1, in <module>

  File "/home/jascha/.virtualenvs/distribute-test/build/distribute/setup.py", line 136, in <module>

    _before_install()

  File "distribute_setup.py", line 371, in _before_install

    _fake_setuptools()

  File "distribute_setup.py", line 440, in _fake_setuptools

    res = _patch_egg_dir(setuptools_location)

  File "distribute_setup.py", line 231, in __no_sandbox

    return function(*args, **kw)

  File "distribute_setup.py", line 355, in _patch_egg_dir

    _rename_path(path)

  File "distribute_setup.py", line 266, in _rename_path

    os.rename(path, new_name)

OSError: [Errno 30] Read-only file system

----------------------------------------
  Rolling back uninstall of distribute
Cleaning up...
Command /home/jascha/.virtualenvs/distribute-test/bin/python2.7 -c "import setuptools, tokenize;__file__='/home/jascha/.virtualenvs/distribute-test/build/distribute/setup.py';exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\r\n', '\n'), __file__, 'exec'))" install --record /tmp/pip-nu7OPy-record/install-record.txt --single-version-externally-managed --compile --install-headers /home/jascha/.virtualenvs/distribute-test/include/site/python2.7 failed with error code 1 in /home/jascha/.virtualenvs/distribute-test/build/distribute
Storing debug log for failure in /home/jascha/.pip/pip.log
```
Steps to reproduce:
```
nix-shell -p pythonPackages.virtualenvwrapper
. virtualenvwrapper.sh && mkvirtualenv distribute-test
pip install distribute==0.6.32
```
The installation works on my debian machine. The reason might be that pip finds distribute/setuptools in the "global" namespace and not inside virtualenv.
```
python -c "import setuptools; print(setuptools.__file__)"
/nix/store/4llbnah80adcgsv7andsajm4dp3fr1q4-python2.7-setuptools-5.8/lib/python2.7/site-packages/setuptools-5.8-py2.7.egg/setuptools/__init__.pyc
```
same command on my debian machine ponts to `/home/jascha/.virtualenvs/distribute-test/lib/python2.7/site-packages/...`

Any ideas? Is this related to #66, #2412 or #2411?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4452
