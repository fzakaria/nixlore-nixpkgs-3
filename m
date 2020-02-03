From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Mon, 03 Feb 2020 20:50:42 +0000
Message-ID: <75827.c581612059@nixpkgs.nixlore.dev>
In-Reply-To: <75827@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#issuecomment-581612059
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, a bunch of (not very informative) test failures in `test_tensorboard.py`:
```
======================================================================
FAIL: test_audio (__main__.TestTensorBoardSummary)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "test_tensorboard.py", line 393, in test_audio
    self.assertTrue(compare_proto(summary.audio('dummy', tensor_N(shape=(42,))), self))
AssertionError: False is not true

======================================================================
FAIL: test_histogram_auto (__main__.TestTensorBoardSummary)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "test_tensorboard.py", line 399, in test_histogram_auto
    self.assertTrue(compare_proto(summary.histogram('dummy', tensor_N(shape=(1024,)), bins='auto', max_bins=5), self))
AssertionError: False is not true

======================================================================
FAIL: test_histogram_doane (__main__.TestTensorBoardSummary)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "test_tensorboard.py", line 405, in test_histogram_doane
    self.assertTrue(compare_proto(summary.histogram('dummy', tensor_N(shape=(1024,)), bins='doane', max_bins=5), self))
AssertionError: False is not true

======================================================================
FAIL: test_histogram_fd (__main__.TestTensorBoardSummary)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "test_tensorboard.py", line 402, in test_histogram_fd
    self.assertTrue(compare_proto(summary.histogram('dummy', tensor_N(shape=(1024,)), bins='fd', max_bins=5), self))
AssertionError: False is not true

======================================================================
FAIL: test_mesh (__main__.TestTensorBoardSummary)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "test_tensorboard.py", line 448, in test_mesh
    self.assertTrue(compare_proto(mesh, self))
AssertionError: False is not true

----------------------------------------------------------------------
Ran 45 tests in 0.534s

FAILED (failures=5, skipped=3)
Traceback (most recent call last):
  File "test/run_test.py", line 455, in <module>
    main()
  File "test/run_test.py", line 448, in main
    raise RuntimeError(message)
RuntimeError: test_tensorboard failed!
builder for '/nix/store/s6fi2ryiy6hrzix7m9gvglvkz0y5dai4-python3.7-pytorch-1.4.0.drv' failed with exit code 1
```
