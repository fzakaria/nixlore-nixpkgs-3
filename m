From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.asyncssh: 1.14.0 -> 1.15.1
Date: Fri, 08 Feb 2019 03:49:09 +0000
Message-ID: <55417.c461681574@nixpkgs.nixlore.dev>
In-Reply-To: <55417@nixpkgs.nixlore.dev>
References: <55417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55417#issuecomment-461681574
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, lots of errors like
```
======================================================================
ERROR: setUpClass (tests.test_x11._TestX11)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-python3.7-asyncssh-1.15.1.drv-0/asyncssh-1.15.1/tests/test_x11.py", line 280, in setUpClass
    super().setUpClass()
  File "/private/tmp/nix-build-python3.7-asyncssh-1.15.1.drv-0/asyncssh-1.15.1/tests/util.py", line 345, in setUpClass
    super().setUpClass()
  File "/private/tmp/nix-build-python3.7-asyncssh-1.15.1.drv-0/asyncssh-1.15.1/tests/util.py", line 325, in setUpClass
    cls._tempdir = tempfile.TemporaryDirectory()
  File "/nix/store/3cgv8dk5hp37b15v581w42dwd7cg0cmn-python3-3.7.2/lib/python3.7/tempfile.py", line 788, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
  File "/nix/store/3cgv8dk5hp37b15v581w42dwd7cg0cmn-python3-3.7.2/lib/python3.7/tempfile.py", line 366, in mkdtemp
    _os.mkdir(file, 0o700)
FileNotFoundError: [Errno 2] No such file or directory: 'xxx/tmpor2i4j6z'
----------------------------------------------------------------------
```

Any ideas @Ma27? (deferring to you because you're helpful)
