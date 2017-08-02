From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xonsh: 0.3.4 -> 0.4.1
Date: Wed, 02 Aug 2017 18:49:52 +0000
Message-ID: <16498.c319763649@nixpkgs.nixlore.dev>
In-Reply-To: <16498@nixpkgs.nixlore.dev>
References: <16498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16498#issuecomment-319763649
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still fails for me on nixos-unstable?
```
wrapping `/nix/store/jd0106mp7zdvg3502k83qj58qhx7jjv9-xonsh-0.4.3/bin/xonsh'...
running install tests
...........................................E
======================================================================
ERROR: test_contexts.test_functor_oneline_onecall_class
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/5kbiq195wl3hgq92lb2ywg8jrnsy7my4-python3.6-nose-1.3.7/lib/python3.6/site-packages/nose/case.py", line 197, in runTest
    self.test(*self.arg)
  File "/tmp/nix-build-xonsh-0.4.3.drv-0/xonsh-0.4.3-src/tests/test_contexts.py", line 251, in test_functor_oneline_onecall_class
    check_exec(s, glbs=glbs, locs=None)
  File "/tmp/nix-build-xonsh-0.4.3.drv-0/xonsh-0.4.3-src/tests/tools.py", line 123, in check_exec
    EXECER.exec(input, **kwargs)
  File "/tmp/nix-build-xonsh-0.4.3.drv-0/xonsh-0.4.3-src/xonsh/__amalgam__.py", line 16152, in exec
    transform=transform)
  File "/tmp/nix-build-xonsh-0.4.3.drv-0/xonsh-0.4.3-src/xonsh/__amalgam__.py", line 16120, in compile
    code = compile(tree, filename, mode)
  File "<xonsh-code>", line 3
SyntaxError: name 'x' is assigned to before global declaration

----------------------------------------------------------------------
Ran 44 tests in 0.539s

FAILED (errors=1)
builder for ‘/nix/store/acmmr1h0p0k1qcvqr8fyvd0ssgdly2q9-xonsh-0.4.3.drv’ failed with exit code 1
error: build of ‘/nix/store/acmmr1h0p0k1qcvqr8fyvd0ssgdly2q9-xonsh-0.4.3.drv’ failed
```
