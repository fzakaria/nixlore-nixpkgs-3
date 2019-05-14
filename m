From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.i3ipc: 1.6.0 -> 1.7.1
Date: Tue, 14 May 2019 16:45:18 +0000
Message-ID: <61176.c492317015@nixpkgs.nixlore.dev>
In-Reply-To: <61176@nixpkgs.nixlore.dev>
References: <61176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61176#issuecomment-492317015
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nix-review pr 61176`

  5 package were build:
- i3-wk-switch
  - python27Packages.i3ipc
  - python27Packages.py3status
  - python37Packages.i3ipc
  - python37Packages.py3status

**but**
```python
$ ./results/i3-wk-switch/bin/i3-wk-switch
Fatal Python error: initsite: Failed to import the site module
Traceback (most recent call last):
  File "/nix/store/2jh8bf3k21hkc7agik6idy5mjr2yljrx-python2.7-setuptools-41.0.1/lib/python2.7/site-packages/site.py", line 73, in <module>
    __boot()
  File "/nix/store/2jh8bf3k21hkc7agik6idy5mjr2yljrx-python2.7-setuptools-41.0.1/lib/python2.7/site-packages/site.py", line 26, in __boot
    import imp  # Avoid import loop in Python 3
  File "/nix/store/zracigqmjvybwpyvpk4g52iajs6ksp31-python3-3.7.3/lib/python3.7/imp.py", line 27, in <module>
    import tokenize
  File "/nix/store/zracigqmjvybwpyvpk4g52iajs6ksp31-python3-3.7.3/lib/python3.7/tokenize.py", line 33, in <module>
    import re
  File "/nix/store/zracigqmjvybwpyvpk4g52iajs6ksp31-python3-3.7.3/lib/python3.7/re.py", line 143, in <module>
    class RegexFlag(enum.IntFlag):
AttributeError: module 'enum' has no attribute 'IntFlag'
```
I'm not using i3 but I expected the standard usage message as in :
```shell
$ /nix/store/xy8dbmqzrlmm83qgp1zp21z052d5vifq-i3-wk-switch-2017-08-21/bin/i3-wk-switch
Usage: /nix/store/xy8dbmqzrlmm83qgp1zp21z052d5vifq-i3-wk-switch-2017-08-21/bin/i3-wk-switch WORKSPACE_NUM
```
