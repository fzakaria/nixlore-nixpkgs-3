From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.moinmoin: 1.9.9 -> 1.9.10
Date: Fri, 08 Mar 2019 17:46:32 +0000
Message-ID: <56970.c471015276@nixpkgs.nixlore.dev>
In-Reply-To: <56970@nixpkgs.nixlore.dev>
References: <56970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56970#issuecomment-471015276
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, fixed the commit. #48589 fails to build with current master, because `setup.cfg` contains an ISO-8859-1 character:

~~~
building
Traceback (most recent call last):
  File "nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 355, in <module>
    setup(**setup_args)
  File "/nix/store/hdqimszjdb2kcl8c6gphxzdjpndjjax6-python-2.7.15/lib/python2.7/distutils/core.py", line 124, in setup
    dist.parse_config_files()
  File "/nix/store/ljrap1k8h1siz4ajhqp1zfz1g4j5s8ww-python2.7-bootstrapped-pip-19.0.3/lib/python2.7/site-packages/setuptools/dist.py", line 702, in parse_config_files
    self._parse_config_files(filenames=filenames)
  File "/nix/store/ljrap1k8h1siz4ajhqp1zfz1g4j5s8ww-python2.7-bootstrapped-pip-19.0.3/lib/python2.7/site-packages/setuptools/dist.py", line 599, in _parse_config_files
    (parser.read_file if six.PY3 else parser.readfp)(reader)
  File "/nix/store/hdqimszjdb2kcl8c6gphxzdjpndjjax6-python-2.7.15/lib/python2.7/ConfigParser.py", line 324, in readfp
    self._read(fp, filename)
  File "/nix/store/hdqimszjdb2kcl8c6gphxzdjpndjjax6-python-2.7.15/lib/python2.7/ConfigParser.py", line 479, in _read
    line = fp.readline()
  File "/nix/store/hdqimszjdb2kcl8c6gphxzdjpndjjax6-python-2.7.15/lib/python2.7/codecs.py", line 314, in decode
    (result, consumed) = self._buffer_decode(data, self.errors, final)
UnicodeDecodeError: 'utf8' codec can't decode byte 0xfc in position 57: invalid start byte
builder for '/nix/store/1mwrwz04zd84cq74lplig6pqpahkghk2-python2.7-moinmoin-1.9.10.drv' failed with exit code 1
error: build of '/nix/store/1mwrwz04zd84cq74lplig6pqpahkghk2-python2.7-moinmoin-1.9.10.drv' failed
~~~
