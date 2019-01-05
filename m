From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dockerfile-parse: init at 0.0.13
Date: Sat, 05 Jan 2019 22:30:00 +0000
Message-ID: <53422.c451696968@nixpkgs.nixlore.dev>
In-Reply-To: <53422@nixpkgs.nixlore.dev>
References: <53422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53422#issuecomment-451696968
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail for `python-snappy`.
```
test_valid_compressed_buffer (test_snappy.SnappyValidBufferTest) ... ok

======================================================================
ERROR: snappy_cffi (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: snappy_cffi
Traceback (most recent call last):
  File "/nix/store/4ag8gng51y7yw6nr3imwyppqfci3j643-python3-3.7.2/lib/python3.7/unittest/loader.py", line 154, in loadTestsFromName
    module = __import__(module_name)
  File "/build/python-snappy-0.5.3/snappy/snappy_cffi.py", line 3, in <module>
    from ._snappy_cffi import ffi, lib
ModuleNotFoundError: No module named 'snappy._snappy_cffi'


----------------------------------------------------------------------
Ran 27 tests in 2.127s

FAILED (errors=1)
Test failed: <unittest.runner.TextTestResult run=27 errors=1 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=27 errors=1 failures=0>
builder for '/nix/store/vs08jm26i6rzidcpyvd67ww0whcwd9kp-python3.7-python-snappy-0.5.3.drv' failed with exit code 1
```
