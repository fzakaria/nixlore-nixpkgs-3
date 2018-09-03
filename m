From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] Revert "arrow-cpp: 0.9.0 -> 0.10.0"
Date: Mon, 03 Sep 2018 18:26:11 +0000
Message-ID: <45991.c418173573@nixpkgs.nixlore.dev>
In-Reply-To: <45991@nixpkgs.nixlore.dev>
References: <45991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45991#issuecomment-418173573
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45991&attempt_id=03bc1816-2ca5-4a09-bf17-88bdae05a5bb)

Attempted: arrow-cpp, python2Packages.pyarrow, python3Packages.pyarrow, parquet-cpp

Partial log (click to expand)
```
    self.module)
  File "/nix/store/s9mj8zzg7b0zj7s0k4rx3hdsiayr3ckn-python-2.7.15/lib/python2.7/unittest/loader.py", line 130, in loadTestsFromNames
    suites = [self.loadTestsFromName(name, module) for name in names]
  File "/nix/store/s9mj8zzg7b0zj7s0k4rx3hdsiayr3ckn-python-2.7.15/lib/python2.7/unittest/loader.py", line 91, in loadTestsFromName
    module = __import__('.'.join(parts_copy))
  File "/private/tmp/nix-build-python2.7-pyarrow-0.9.0.drv-0/apache-arrow-0.9.0/python/pyarrow/__init__.py", line 47, in <module>
    from pyarrow.lib import cpu_count, set_cpu_count
ImportError: No module named lib
builder for '/nix/store/bznmjssxzn2pbgcl7fsn7dhpdss388w1-python2.7-pyarrow-0.9.0.drv' failed with exit code 1
error: build of '/nix/store/7g931lp1rj1fhcwppwrhm5jhnyp56jb1-python3.6-pyarrow-0.9.0.drv', '/nix/store/bznmjssxzn2pbgcl7fsn7dhpdss388w1-python2.7-pyarrow-0.9.0.drv' failed
```
