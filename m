From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 0.9.0 -> 0.10.0
Date: Thu, 04 Oct 2018 00:26:52 +0000
Message-ID: <47832.c426846153@nixpkgs.nixlore.dev>
In-Reply-To: <47832@nixpkgs.nixlore.dev>
References: <47832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47832#issuecomment-426846153
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47832&attempt_id=acc18a66-7f82-4e88-b803-a6e99bc646ef)

Attempted: arrow-cpp, parquet-cpp, python2Packages.pyarrow, python3Packages.pyarrow

Partial log (click to expand)
```
    suites = [self.loadTestsFromName(name, module) for name in names]
  File "/nix/store/rpyns4fjgvdwc2v81xjkyv6d0mz3q6ay-python3-3.6.6/lib/python3.6/unittest/loader.py", line 219, in <listcomp>
    suites = [self.loadTestsFromName(name, module) for name in names]
  File "/nix/store/rpyns4fjgvdwc2v81xjkyv6d0mz3q6ay-python3-3.6.6/lib/python3.6/unittest/loader.py", line 153, in loadTestsFromName
    module = __import__(module_name)
  File "/private/tmp/nix-build-python3.6-pyarrow-0.10.0.drv-0/apache-arrow-0.10.0/python/pyarrow/__init__.py", line 50, in <module>
    import pyarrow.compat as compat
AttributeError: module 'pyarrow' has no attribute 'compat'
builder for '/nix/store/b5jyxmqadhkg07r750nwqvam4caac026-python3.6-pyarrow-0.10.0.drv' failed with exit code 1
error: build of '/nix/store/7fzs8059v77pwkrn996vbmqp6c75i87g-python2.7-pyarrow-0.10.0.drv', '/nix/store/b5jyxmqadhkg07r750nwqvam4caac026-python3.6-pyarrow-0.10.0.drv' failed
```
