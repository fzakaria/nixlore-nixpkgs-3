From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: wrap with openmp in LD_LIBRARY_PATH
Date: Tue, 23 Oct 2018 22:26:04 +0000
Message-ID: <48926.c432444254@nixpkgs.nixlore.dev>
In-Reply-To: <48926@nixpkgs.nixlore.dev>
References: <48926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48926#issuecomment-432444254
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @FRidh @costrouc @xeji @orivej this follows up on my original intention to make `mkl` "just work", but without blowing up the size on disk with new versions for each `stdenv`.  

Using this, I can successfully build `numpy` off the `staging` branch and pass all of the tests except for this one:
```
msg        = 'Warning: neither f2py nor f2py3 nor f2py3.6 found in path'
success    = False
version    = sys.version_info(major=3, minor=6, micro=7, releaselevel='final', serial=0)

/nix/store/srycdc4h12dvdygp23vv8ld138jjkawv-python3.6-numpy-1.15.2/lib/python3.6/site-packages/numpy/tests/test_scripts.py:93: AssertionError
= 1 failed, 4979 passed, 41 skipped, 88 deselected, 9 xfailed in 72.91 seconds =
```
which is significantly further than I get without it (fails immediately otherwise).

Moreover, this package also builds and tests with mkl + openmp:
https://github.com/bhipple/nixpkgs/commit/508c54ed7539ac6bc9fe509ee8bb8b373e5f3bbd

(Note that I'm adding `mkl` itself to the path in the above test, but not `openmp`; it has the same issue where it doesn't add `SO_NEEDED` entries and instead lets users fill it in with the env.  Since that one isn't proprietary, I'm going to fix it up with a patch in the build before submitting, but that's a separate PR.)
