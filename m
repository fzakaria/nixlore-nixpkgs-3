From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.xapian: init -> 1.4.8
Date: Sat, 08 Dec 2018 13:13:26 +0000
Message-ID: <49662.r182943695@nixpkgs.nixlore.dev>
In-Reply-To: <49662@nixpkgs.nixlore.dev>
References: <49662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49662#pullrequestreview-182943695
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Building this with Python 3 results in the following error locally:
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sykvsqgx21lzm2a2pbm0c6xr0kp7vrd6-python3.6-xapian-bindings-python-1.4.8
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sykvsqgx21lzm2a2pbm0c6xr0kp7vrd6-python3.6-xapian-bindings-python-1.4.8/lib
patching script interpreter paths in /nix/store/sykvsqgx21lzm2a2pbm0c6xr0kp7vrd6-python3.6-xapian-bindings-python-1.4.8
checking for references to /build in /nix/store/sykvsqgx21lzm2a2pbm0c6xr0kp7vrd6-python3.6-xapian-bindings-python-1.4.8...
Failed to import the site module
Traceback (most recent call last):
  File "/nix/store/cx4364dn6qx4xci990q1bk6i5z4880kw-python2.7-setuptools-40.2.0/lib/python2.7/site-packages/site.py", line 73, in <module>
    __boot()
  File "/nix/store/cx4364dn6qx4xci990q1bk6i5z4880kw-python2.7-setuptools-40.2.0/lib/python2.7/site-packages/site.py", line 26, in __boot
    import imp  # Avoid import loop in Python 3
  File "/nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/lib/python3.6/imp.py", line 27, in <module>
    import tokenize
  File "/nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/lib/python3.6/tokenize.py", line 33, in <module>
    import re
  File "/nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/lib/python3.6/re.py", line 142, in <module>
    class RegexFlag(enum.IntFlag):
AttributeError: module 'enum' has no attribute 'IntFlag'
builder for '/nix/store/kzf83wyn0qhhr5iki3j85dzqsbz7370c-python3.6-xapian-bindings-python-1.4.8.drv' failed with exit code 1
```
Is it possible to fix it? I'm not that happy to merge Python2 only stuff into master these days as Python 2 will be EOLed in about a year.
