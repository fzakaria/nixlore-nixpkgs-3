From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Flexget: 2.17.14 -> 2.17.20 & Python: 2.7 -> 3.6
Date: Thu, 20 Dec 2018 15:03:12 +0000
Message-ID: <52529.c449027511@nixpkgs.nixlore.dev>
In-Reply-To: <52529@nixpkgs.nixlore.dev>
References: <52529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52529#issuecomment-449027511
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building with `python27` removed yields
```
$ nix-build -A flexget
these derivations will be built:
  /nix/store/bam7hlz4av1jh39m4npfmkvx3gc77p0s-FlexGet-2.17.20.drv
building '/nix/store/bam7hlz4av1jh39m4npfmkvx3gc77p0s-FlexGet-2.17.20.drv'...
unpacking sources
unpacking source archive /nix/store/s7nzc484r5hqxh207cr481c3x3m61ss2-FlexGet-2.17.20.tar.gz
source root is FlexGet-2.17.20
setting SOURCE_DATE_EPOCH to timestamp 1544752955 of file FlexGet-2.17.20/setup.cfg
patching sources
configuring
building
Failed to import the site module
Traceback (most recent call last):
  File "/nix/store/vprk5i2jrlc0q7g3ip4xd4al51p6ydyg-python2.7-setuptools-40.6.2/lib/python2.7/site-packages/site.py", line 73, in <module>
    __boot()
  File "/nix/store/vprk5i2jrlc0q7g3ip4xd4al51p6ydyg-python2.7-setuptools-40.6.2/lib/python2.7/site-packages/site.py", line 26, in __boot
    import imp  # Avoid import loop in Python 3
  File "/nix/store/gawjnyhb54aq4qby8vk9glh3pn1iyaqn-python3-3.6.7/lib/python3.6/imp.py", line 27, in <module>
    import tokenize
  File "/nix/store/gawjnyhb54aq4qby8vk9glh3pn1iyaqn-python3-3.6.7/lib/python3.6/tokenize.py", line 33, in <module>
    import re
  File "/nix/store/gawjnyhb54aq4qby8vk9glh3pn1iyaqn-python3-3.6.7/lib/python3.6/re.py", line 142, in <module>
    class RegexFlag(enum.IntFlag):
AttributeError: module 'enum' has no attribute 'IntFlag'
builder for '/nix/store/bam7hlz4av1jh39m4npfmkvx3gc77p0s-FlexGet-2.17.20.drv' failed with exit code 1
error: build of '/nix/store/bam7hlz4av1jh39m4npfmkvx3gc77p0s-FlexGet-2.17.20.drv' failed
```
which tells us that somehow, `python27` still gets in there and is mixed up with `python36`. That's why I wanted to avoid having two Python versions in the first place.
Maybe this is caused by `deluge` being built with `python27`. Do we really need `deluge` in `propagatedBuildInputs`? Can we build it with `python36`?
