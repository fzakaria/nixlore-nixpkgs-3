From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 0.10.0 -> 0.11.0
Date: Mon, 08 Oct 2018 18:33:15 +0000
Message-ID: <48059.c427936316@nixpkgs.nixlore.dev>
In-Reply-To: <48059@nixpkgs.nixlore.dev>
References: <48059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48059#issuecomment-427936316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48059&attempt_id=e135c8e5-f083-416d-a310-bdbc80005911)

Attempted: arrow-cpp, python2Packages.pyarrow, python3Packages.pyarrow

Partial log (click to expand)
```
    suites = [self.loadTestsFromName(name, module) for name in names]
  File "/nix/store/rpyns4fjgvdwc2v81xjkyv6d0mz3q6ay-python3-3.6.6/lib/python3.6/unittest/loader.py", line 219, in <listcomp>
    suites = [self.loadTestsFromName(name, module) for name in names]
  File "/nix/store/rpyns4fjgvdwc2v81xjkyv6d0mz3q6ay-python3-3.6.6/lib/python3.6/unittest/loader.py", line 153, in loadTestsFromName
    module = __import__(module_name)
  File "/private/tmp/nix-build-python3.6-pyarrow-0.11.0.drv-0/apache-arrow-0.11.0/python/pyarrow/__init__.py", line 45, in <module>
    import pyarrow.compat as compat
AttributeError: module 'pyarrow' has no attribute 'compat'
builder for '/nix/store/79iravzwimfnrjwc6za5fx8lvgrp6a6i-python3.6-pyarrow-0.11.0.drv' failed with exit code 1
error: build of '/nix/store/3snx2bkxz7igjyvaj8b0i93z51dak1cg-python2.7-pyarrow-0.11.0.drv', '/nix/store/79iravzwimfnrjwc6za5fx8lvgrp6a6i-python3.6-pyarrow-0.11.0.drv' failed
```
