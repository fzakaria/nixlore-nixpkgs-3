From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coz: init at 0.2.0
Date: Thu, 03 Oct 2019 12:56:28 +0000
Message-ID: <68981.c537933236@nixpkgs.nixlore.dev>
In-Reply-To: <68981@nixpkgs.nixlore.dev>
References: <68981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68981#issuecomment-537933236
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently hitting this issue where the program fails if PYTHONPATH is set. The script should probably be more hermetic to the environment:
```
$ /nix/store/y81ql1b3vgw6gl13zrsm91x72wqnh8bm-coz-0.2.0/bin/coz run --- ./inst/bin/nix-env -q
Fatal Python error: initsite: Failed to import the site module
Traceback (most recent call last):
  File "/nix/store/vvr1zh2v02dw3i4wd2gq3xnv0l3cjlv5-python2.7-setuptools-40.8.0/lib/python2.7/site-packages/site.py", line 73, in <module>
    __boot()
  File "/nix/store/vvr1zh2v02dw3i4wd2gq3xnv0l3cjlv5-python2.7-setuptools-40.8.0/lib/python2.7/site-packages/site.py", line 26, in __boot
    import imp  # Avoid import loop in Python 3
  File "/nix/store/k0igqpz995nmxwf6piyd5jjpcc7gcnyc-python3-3.7.4/lib/python3.7/imp.py", line 27, in <module>
    import tokenize
  File "/nix/store/k0igqpz995nmxwf6piyd5jjpcc7gcnyc-python3-3.7.4/lib/python3.7/tokenize.py", line 33, in <module>
    import re
  File "/nix/store/k0igqpz995nmxwf6piyd5jjpcc7gcnyc-python3-3.7.4/lib/python3.7/re.py", line 143, in <module>
    class RegexFlag(enum.IntFlag):
AttributeError: module 'enum' has no attribute 'IntFlag'
```
I'm not sure why there is a python2.7 path in there or why enu
