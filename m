From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: fix for zstd 1.3.6+
Date: Wed, 24 Oct 2018 00:52:28 +0000
Message-ID: <48928.c432472988@nixpkgs.nixlore.dev>
In-Reply-To: <48928@nixpkgs.nixlore.dev>
References: <48928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48928#issuecomment-432472988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48928&attempt_id=d42669e9-ce7d-452c-9b74-a6acc902c07f)

Attempted: arrow-cpp, python2Packages.pyarrow, python3Packages.pyarrow

Partial log (click to expand)
```
    suites = [self.loadTestsFromName(name, module) for name in names]
  File "/nix/store/0mha803yql9q7b6h93m8940z3sjbhiy8-python3-3.6.6/lib/python3.6/unittest/loader.py", line 219, in <listcomp>
    suites = [self.loadTestsFromName(name, module) for name in names]
  File "/nix/store/0mha803yql9q7b6h93m8940z3sjbhiy8-python3-3.6.6/lib/python3.6/unittest/loader.py", line 153, in loadTestsFromName
    module = __import__(module_name)
  File "/private/tmp/nix-build-python3.6-pyarrow-0.11.0.drv-0/apache-arrow-0.11.0/python/pyarrow/__init__.py", line 45, in <module>
    import pyarrow.compat as compat
AttributeError: module 'pyarrow' has no attribute 'compat'
builder for '/nix/store/z5zqhsq3x866w83awxynrpvpvcx2gabm-python3.6-pyarrow-0.11.0.drv' failed with exit code 1
error: build of '/nix/store/z5zqhsq3x866w83awxynrpvpvcx2gabm-python3.6-pyarrow-0.11.0.drv', '/nix/store/z9g3spxg9vvgn69lbn2lpxixf2gz1z4c-python2.7-pyarrow-0.11.0.drv' failed
```
