From: "photm5" <photm5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pycryptodome build fails (due to some unit test) on unstable on 32bit
Date: Fri, 20 Oct 2017 16:07:46 +0000
Message-ID: <30613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30613
X-GitHub-Login: photm5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
..................................................................
======================================================================
ERROR: test2 (Crypto.SelfTest.Protocol.test_KDF.scrypt_Tests)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "build/lib.linux-i686-2.7/Crypto/SelfTest/Protocol/test_KDF.py", line 395, in test2
    output = scrypt(tv.P, tv.S, tv.dkLen, tv.N, tv.r, tv.p)
  File "build/lib.linux-i686-2.7/Crypto/Protocol/KDF.py", line 376, in scrypt
    raise ValueError("Error %X while running scrypt" % result)
ValueError: Error 2 while running scrypt

----------------------------------------------------------------------
Ran 22205 tests in 720.337s

FAILED (errors=1)
Traceback (most recent call last):
  File "nix_run_setup.py", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 607, in <module>
    sources=['src/strxor.c']),
  File "/nix/store/d5cjkpik1vw9z9638246z508y2zbsdgf-python-2.7.14/lib/python2.7/distutils/core.py", line 151, in setup
    dist.run_commands()
  File "/nix/store/d5cjkpik1vw9z9638246z508y2zbsdgf-python-2.7.14/lib/python2.7/distutils/dist.py", line 953, in run_commands
    self.run_command(cmd)
  File "/nix/store/d5cjkpik1vw9z9638246z508y2zbsdgf-python-2.7.14/lib/python2.7/distutils/dist.py", line 972, in run_command
    cmd_obj.run()
  File "setup.py", line 420, in run
    SelfTest.run(module=moduleObj, verbosity=self.verbose, stream=sys.stdout, config=self.config)
  File "build/lib.linux-i686-2.7/Crypto/SelfTest/__init__.py", line 76, in run
    raise SelfTestError("Self-test failed", result)
Crypto.SelfTest.SelfTestError: ('Self-test failed', <unittest.runner.TextTestResult run=22205 errors=1 failures=0>)
builder for ‘/nix/store/faz07c6m5ibqiby3s0r9msj0fmmdphix-python2.7-pycryptodome-3.4.7.drv’ failed with exit code 1                                                      
error: build of ‘/nix/store/faz07c6m5ibqiby3s0r9msj0fmmdphix-python2.7-pycryptodome-3.4.7.drv’ failed   
```
### Steps to reproduce
```
git checkout b17ec549a14a4b3fb8cdfff914afddd65fee942e
nix-build -A pythonPackages.pycryptodome
```
## Technical details

* System: `18.03.git.1b1fc65 (Impala)`
* Nix version: `nix-env (Nix) 1.11.14` (But this probably doesn't matter, since Nix from nixpkgs is used?)
* Nixpkgs version: `git describe HEAD`: `17.09-beta-3915-gb17ec549a1`
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30613
