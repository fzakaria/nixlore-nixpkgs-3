From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yq: 2.8.1 -> 2.9.2
Date: Thu, 14 Nov 2019 21:48:28 +0000
Message-ID: <73424.c554095718@nixpkgs.nixlore.dev>
In-Reply-To: <73424@nixpkgs.nixlore.dev>
References: <73424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73424#issuecomment-554095718
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests fail now with a different error:
```
Run tests sequentially                                     
0:00:00 load avg: 1.74 [1/1] test
test test crashed -- Traceback (most recent call last):
  File "/nix/store/gpnm7i19lpj8p43mjrdw03d0hjalmskl-python3-3.7.5/lib/python3.7/test/libregrtest/runtest.py", line 270, in _runtest_inner
    refleak = _runtest_inner2(ns, test_name)
  File "/nix/store/gpnm7i19lpj8p43mjrdw03d0hjalmskl-python3-3.7.5/lib/python3.7/test/libregrtest/runtest.py", line 221, in _runtest_inner2
    the_module = importlib.import_module(abstest)
  File "/nix/store/gpnm7i19lpj8p43mjrdw03d0hjalmskl-python3-3.7.5/lib/python3.7/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1006, in _gcd_import
  File "<frozen importlib._bootstrap>", line 983, in _find_and_load
  File "<frozen importlib._bootstrap>", line 965, in _find_and_load_unlocked
ModuleNotFoundError: No module named 'test.test'

test failed                                                

== Tests result: FAILURE ==                                

1 test failed:                                             
    test                                                   

Total duration: 57 ms                                      
Tests result: FAILURE
```
Looks like we could fix it by calling the testing framework properly but I don't have the time to figure that out, right now.
