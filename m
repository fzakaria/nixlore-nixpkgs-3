From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.asyncssh: init at 1.13.0
Date: Tue, 15 May 2018 14:21:09 +0000
Message-ID: <40527.c389184727@nixpkgs.nixlore.dev>
In-Reply-To: <40527@nixpkgs.nixlore.dev>
References: <40527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40527#issuecomment-389184727
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs some fixing:
```
======================================================================
ERROR: sspi_stub (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: sspi_stub
Traceback (most recent call last):
  File "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/lib/python3.6/unittest/loader.py", line 153, in loadTestsFromName
    module = __import__(module_name)
  File "/build/asyncssh-1.12.2/tests/sspi_stub.py", line 15, in <module>
    from asyncssh.gss_win32 import ASC_RET_INTEGRITY, ISC_RET_INTEGRITY
  File "/build/asyncssh-1.12.2/asyncssh/gss_win32.py", line 18, in <module>
    from sspi import ClientAuth, ServerAuth
ModuleNotFoundError: No module named 'sspi'
----------------------------------------------------------------------
Ran 845 tests in 276.445s
FAILED (errors=1, skipped=24)
Test failed: <unittest.runner.TextTestResult run=845 errors=1 failures=0>
/bin/sh: openssl: not found
/bin/sh: ssh: not found
```
