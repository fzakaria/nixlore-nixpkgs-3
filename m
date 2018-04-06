From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_pytorch:_0.2.0_=E2=86=92_0.3.1_with_CUDA_and_cu?= =?utf-8?q?DNN?=
Date: Fri, 06 Apr 2018 22:56:55 +0000
Message-ID: <38530.c379405664@nixpkgs.nixlore.dev>
In-Reply-To: <38530@nixpkgs.nixlore.dev>
References: <38530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38530#issuecomment-379405664
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We may yet have to disable tests even for non-CUDA builds, because the “distributed tests for the TCP backend with file init_method” seem to fail in the sandbox with errors like this.

```
Running distributed tests for the TCP backend with file init_method
Process process 2:
Traceback (most recent call last):
  File "/nix/store/lp7x6ziq5b2zihgad0i8a28xxvz5vnrr-python3-3.6.4/lib/python3.6/multiprocessing/process.py", line 258, in _bootstrap
    self.run()
  File "/nix/store/lp7x6ziq5b2zihgad0i8a28xxvz5vnrr-python3-3.6.4/lib/python3.6/multiprocessing/process.py", line 93, in run
    self._target(*self._args, **self._kwargs)
  File "./test_distributed.py", line 551, in _run
    getattr(self, self.id().split(".")[2])()
  File "./test_distributed.py", line 510, in wrapper
    fn(self)
  File "./test_distributed.py", line 462, in test_all_gather
    group, group_id, rank = self._init_global_test()
  File "./test_distributed.py", line 111, in _init_global_test
    group = [i for i in range(0, dist.get_world_size())]
  File "/nix/store/xc4ipwb39f4gwblrkkanb0cpmqxin6zm-python3.6-pytorch-0.3.1/lib/python3.6/site-packages/torch/distributed/__init__.py", line 120, in get_worl
d_size
    assert torch.distributed._initialized
AssertionError
