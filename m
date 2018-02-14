From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micawber: init at 0.3.5
Date: Wed, 14 Feb 2018 00:11:51 +0000
Message-ID: <34948.c365450136@nixpkgs.nixlore.dev>
In-Reply-To: <34948@nixpkgs.nixlore.dev>
References: <34948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34948#issuecomment-365450136
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test don't work. Can someone give me a hint how to get it working?
```
checking for references to /tmp/nix-build-python3.6-micawber-0.3.4.drv-0 in /nix/store/66p8373pfr4p2spr6y0kc39y88wvw8zf-python3.6-micawber-0.3.4...
running install tests
running test
running egg_info
writing micawber.egg-info/PKG-INFO
writing dependency_links to micawber.egg-info/dependency_links.txt
writing top-level names to micawber.egg-info/top_level.txt
reading manifest file 'micawber.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'micawber.egg-info/SOURCES.txt'
running build_ext
runtests (unittest.loader._FailedTest) ... ERROR

======================================================================
ERROR: runtests (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: runtests
Traceback (most recent call last):
  File "/nix/store/87wc186a9xq5y6yxvar6f2sm5cbqzpzr-python3-3.6.4/lib/python3.6/unittest/loader.py", line 153, in loadTestsFromName
    module = __import__(module_name)
ModuleNotFoundError: No module named 'runtests'


----------------------------------------------------------------------
Ran 1 test in 0.000s

FAILED (errors=1)
Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
builder for ‘/nix/store/vigdmz21p511z4jfwzk6wa2r3avl1pc5-python3.6-micawber-0.3.4.drv’ failed with exit code 1
error: build of ‘/nix/store/vigdmz21p511z4jfwzk6wa2r3avl1pc5-python3.6-micawber-0.3.4.drv’ failed
```
It may just need one dependency, but i don't know.

https://github.com/coleifer/micawber/blob/master/setup.py#L40
