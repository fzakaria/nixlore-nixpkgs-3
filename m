From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pypy: 4.0.1 -> 5.1.1
Date: Tue, 10 May 2016 20:52:56 +0000
Message-ID: <15366.c218287851@nixpkgs.nixlore.dev>
In-Reply-To: <15366@nixpkgs.nixlore.dev>
References: <15366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15366#issuecomment-218287851
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got one failure
```
======================================================================
ERROR: testStored (test.test_zipfile64.TestsWithSourceFile)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-pypy-5.1.1.drv-0/pypy-pypy-b0a649e90b66/lib-python/2.7/test/test_zipfile64.py", line 83, in testStored
    self.zipTest(f, zipfile.ZIP_STORED)
  File "/tmp/nix-build-pypy-5.1.1.drv-0/pypy-pypy-b0a649e90b66/lib-python/2.7/test/test_zipfile64.py", line 56, in zipTest
    zipfp.writestr("testfn%d" % num, self.data)
  File "/tmp/nix-build-pypy-5.1.1.drv-0/pypy-pypy-b0a649e90b66/lib-python/2.7/zipfile.py", line 1248, in writestr
    self.fp.write(bytes)
IOError: [Errno 28] No space left on device: '<fdopen>'

----------------------------------------------------------------------
Ran 4 tests in 186.267s

FAILED (errors=1)
Traceback (most recent call last):
  File "/tmp/nix-build-pypy-5.1.1.drv-0/pypy-pypy-b0a649e90b66/pypy/tool/pytest/run-script/regrverbose.py", line 14, in <module>
    indirect_test()
  File "/tmp/nix-build-pypy-5.1.1.drv-0/pypy-pypy-b0a649e90b66/lib-python/2.7/test/test_zipfile64.py", line 156, in test_main
    run_unittest(TestsWithSourceFile, OtherTests)
  File "/tmp/nix-build-pypy-5.1.1.drv-0/pypy-pypy-b0a649e90b66/lib-python/2.7/test/test_support.py", line 1450, in run_unittest
    _run_suite(suite)
  File "/tmp/nix-build-pypy-5.1.1.drv-0/pypy-pypy-b0a649e90b66/lib-python/2.7/test/test_support.py", line 1404, in _run_suite
    raise TestFailed(err)
TestFailed: Traceback (most recent call last):
  File "/tmp/nix-build-pypy-5.1.1.drv-0/pypy-pypy-b0a649e90b66/lib-python/2.7/test/test_zipfile64.py", line 83, in testStored
    self.zipTest(f, zipfile.ZIP_STORED)
  File "/tmp/nix-build-pypy-5.1.1.drv-0/pypy-pypy-b0a649e90b66/lib-python/2.7/test/test_zipfile64.py", line 56, in zipTest
    zipfp.writestr("testfn%d" % num, self.data)
  File "/tmp/nix-build-pypy-5.1.1.drv-0/pypy-pypy-b0a649e90b66/lib-python/2.7/zipfile.py", line 1248, in writestr
    self.fp.write(bytes)
IOError: [Errno 28] No space left on device: '<fdopen>'
```
