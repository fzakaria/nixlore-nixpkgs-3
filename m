From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 0.10.0 -> 0.11.0
Date: Mon, 08 Oct 2018 19:18:18 +0000
Message-ID: <48066.c427949372@nixpkgs.nixlore.dev>
In-Reply-To: <48066@nixpkgs.nixlore.dev>
References: <48066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48066#issuecomment-427949372
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48066&attempt_id=acd59ded-c401-41f5-8458-b24822cf7d88)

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
builder for '/nix/store/l958k2bk53aifi32smrlcmwrgfh4jywp-python3.6-pyarrow-0.11.0.drv' failed with exit code 1
error: build of '/nix/store/9f75qnljivfb985hpjwryarik1f1kp2l-python2.7-pyarrow-0.11.0.drv', '/nix/store/l958k2bk53aifi32smrlcmwrgfh4jywp-python3.6-pyarrow-0.11.0.drv' failed
```
