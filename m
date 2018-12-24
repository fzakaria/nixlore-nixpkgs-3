From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: 0.4.1 -> 1.0.0
Date: Mon, 24 Dec 2018 13:37:44 +0000
Message-ID: <52437.c449735404@nixpkgs.nixlore.dev>
In-Reply-To: <52437@nixpkgs.nixlore.dev>
References: <52437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52437#issuecomment-449735404
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also breaks the CUDA build I think, but it's possibly nondeterministic:

```
..sssss.........
======================================================================
FAIL: test_queue_reduction (__main__.DistributedDataParallelTest)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "test_c10d.py", line 450, in wrapper
    self._join_processes(fn)
  File "test_c10d.py", line 495, in _join_processes
    self._check_return_codes(elapsed_time)
  File "test_c10d.py", line 510, in _check_return_codes
    self.assertEqual(first_process.exitcode, 0)
  File "/build/source/test/common_utils.py", line 439, in assertEqual
    super(TestCase, self).assertLessEqual(abs(x - y), prec, message)
AssertionError: 1 not less than or equal to 1e-05 :

======================================================================
FAIL: test_sync_reduction (__main__.DistributedDataParallelTest)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "test_c10d.py", line 450, in wrapper
    self._join_processes(fn)
  File "test_c10d.py", line 495, in _join_processes
    self._check_return_codes(elapsed_time)
  File "test_c10d.py", line 510, in _check_return_codes
    self.assertEqual(first_process.exitcode, 0)
  File "/build/source/test/common_utils.py", line 439, in assertEqual
    super(TestCase, self).assertLessEqual(abs(x - y), prec, message)
AssertionError: 1 not less than or equal to 1e-05 :
```
