From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Some python libraries, mostly scrapying-related
Date: Thu, 09 May 2019 19:57:59 +0000
Message-ID: <60775.c491043935@nixpkgs.nixlore.dev>
In-Reply-To: <60775@nixpkgs.nixlore.dev>
References: <60775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60775#issuecomment-491043935
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing on NixOS with sandboxing :

Result of `nix-review pr 60775` [1](https://github.com/Mic92/nix-review)

  3 package failed to build:
- python27Packages.backports-datetime-fromisoformat
  - python27Packages.betterreads
  - python27Packages.enolib

  22 package were build:
- python27Packages.cfscrape
  - python27Packages.docxtotxt
  - python27Packages.python-datemath
  - python27Packages.rauth
  - python27Packages.rules
  - python27Packages.scrapinghub
  - python27Packages.scrapy-crawlera
  - python27Packages.sqlitedict
  - python37Packages.backports-datetime-fromisoformat
  - python37Packages.betterreads
  - python37Packages.cfscrape
  - python37Packages.docxtotxt
  - python37Packages.enolib
  - python37Packages.monkeytype
  - python37Packages.python-datemath
  - python37Packages.rauth
  - python37Packages.retype
  - python37Packages.rules
  - python37Packages.scrapinghub
  - python37Packages.scrapy-crawlera
  - python37Packages.shub
  - python37Packages.sqlitedict

---
Log excerpt for python27Packages.backports-datetime-fromisoformat (Py3 only?)
```
creating build/lib.linux-x86_64-2.7/backports/datetime_fromisoformat
copying backports/datetime_fromisoformat/__init__.py -> build/lib.linux-x86_64-2.7/backports/datetime_fromisoformat
running build_ext
building 'backports._datetime_fromisoformat' extension
creating build/temp.linux-x86_64-2.7
creating build/temp.linux-x86_64-2.7/backports
creating build/temp.linux-x86_64-2.7/backports/datetime_fromisoformat
gcc -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -I/nix/store/29xfvq39h5z7af90id0zaa4a09vgpsm7-python-2.7.16/include/python2.7 -c backports/datetime_fromisoformat/module.c -o build/temp.linux-x86_64-2.7/backports/datetime_fromisoformat/module.o
backports/datetime_fromisoformat/module.c: In function ‘init_datetime_fromisoformat’:
backports/datetime_fromisoformat/module.c:75:30: error: ‘module’ undeclared (first use in this function); did you mean ‘modfl’?
     initialize_timezone_code(module);
                              ^~~~~~
                              modfl
backports/datetime_fromisoformat/module.c:75:30: note: each undeclared identifier is reported only once for each function it appears in
error: command 'gcc' failed with exit status 1
```
---
Log excerpt for python27Packages.enolib (Py3 only?)
```
============================= test session starts ==============================
platform linux2 -- Python 2.7.16, pytest-4.2.1, py-1.7.0, pluggy-0.8.1
hypothesis profile 'default' -> database=DirectoryBasedExampleDatabase('/build/source/.hypothesis/examples')
rootdir: /build/source, inifile: setup.cfg
plugins: cov-2.6.1, hypothesis-4.7.3
collected 0 items / 117 errors
```
