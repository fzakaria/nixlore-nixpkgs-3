From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to Install PyTorch CUDA on non NixOS Machines
Date: Tue, 28 Aug 2018 11:55:38 +0000
Message-ID: <45692.c416556810@nixpkgs.nixlore.dev>
In-Reply-To: <45692@nixpkgs.nixlore.dev>
References: <45692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45692#issuecomment-416556810
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you say what error you get? Note that pytorch is already packaged in nix. It currently fails with this error:
```
======================================================================
FAIL: test_gesv (test_autograd.TestAutograd)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-python3.6-pytorch-0.4.0.drv-0/source/test/common.py", line 66, in wrapper
    fn(*args, **kwargs)
  File "/tmp/nix-build-python3.6-pytorch-0.4.0.drv-0/source/test/test_autograd.py", line 3152, in do_test
    check(name)
  File "/tmp/nix-build-python3.6-pytorch-0.4.0.drv-0/source/test/test_autograd.py", line 3078, in check
    self.assertEqual(unpack_variables(output_variable), output_tensor)
  File "/tmp/nix-build-python3.6-pytorch-0.4.0.drv-0/source/test/common.py", line 251, in assertEqual
    self.assertEqual(x_, y_, prec, message)
  File "/tmp/nix-build-python3.6-pytorch-0.4.0.drv-0/source/test/common.py", line 243, in assertEqual
    assertTensorsEqual(x, y)
  File "/tmp/nix-build-python3.6-pytorch-0.4.0.drv-0/source/test/common.py", line 235, in assertTensorsEqual
    self.assertLessEqual(max_err, prec, message)
AssertionError: tensor(2.5489) not less than or equal to 1e-05 :

----------------------------------------------------------------------
Ran 784 tests in 69.388s

FAILED (failures=1, errors=1, skipped=7)
Traceback (most recent call last):
  File "test/run_test.py", line 354, in <module>
    main()
  File "test/run_test.py", line 346, in main
    raise RuntimeError(message)
RuntimeError: test_autograd failed!
```
https://hydra.nixos.org/build/80376800/nixlog/1

Perhaps the maintainer @teh will have some idea.
