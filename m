From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] faker: 0.0.4 -> 0.7.17 (and related changes)
Date: Tue, 04 Jul 2017 01:14:36 +0000
Message-ID: <27106.c312757881@nixpkgs.nixlore.dev>
In-Reply-To: <27106@nixpkgs.nixlore.dev>
References: <27106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27106#issuecomment-312757881
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same errors when invoking `nox-review wip` locally.
```
======================================================================
ERROR: __main__ (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: __main__
Traceback (most recent call last):
  File "/nix/store/v96ayp4hp476fqabmx86vgvwcn8wb7f9-python3-3.6.1/lib/python3.6/unittest/loader.py", line 153, in loadTestsFromName
    module = __import__(module_name)
  File "/tmp/nix-build-dkimpy-0.6.1.drv-0/dkimpy-0.6.1/dkim/__main__.py", line 4, in <module>
    from tests import test_suite
ModuleNotFoundError: No module named 'tests'


----------------------------------------------------------------------
Ran 154 tests in 0.793s

FAILED (errors=1)
Test failed: <unittest.runner.TextTestResult run=154 errors=1 failures=0>
config.status: creating build/bin/b4b5-archfix
error: Test failed: <unittest.runner.TextTestResult run=154 errors=1 failures=0>
config.status: creating build/bin/rb-archfix
config.status: creating build/contrib/check_perms_grsecurity.py
builder for ‘/nix/store/9l97yy47i0npcq3idpjsqhbsp3x1k3x0-dkimpy-0.6.1.drv’ failed with exit code 1
error: build of ‘/nix/store/9l97yy47i0npcq3idpjsqhbsp3x1k3x0-dkimpy-0.6.1.drv’ failed
The invocation of "nix-build -A python27Packages.email_validator -A hash-slinger -A python36Packages.python-etcd -A python36Packages.sqlobject -A python36Packages.dkimpy -A python36Packages.ansible_2_2 -A python36Packages.email_validator -A dkimpy -A python27Packages.dns -A electrum-ltc -A python27Packages.ntfy -A dd-agent -A python36Packages.faker -A ntfy -A python36Packages.sleekxmpp -A python27Packages.sipsimple -A python27Packages.dkimpy -A python36Packages.ansible -A electrum-dash -A python27Packages.ansible_2_2 -A python27Packages.sleekxmpp -A mailman -A python36Packages.ukpostcodeparser -A electrum -A python27Packages.ansible_2_3 -A ansible -A python36Packages.dns -A python27Packages.python-etcd -A python27Packages.ansible2 -A python27Packages.sqlobject -A python27Packages.ansible -A python36Packages.ansible_2_1 -A python27Packages.FormEncode -A python36Packages.FormEncode -A kargo -A blink -A python27Packages.ukpostcodeparser -A python27Packages.faker -A python27Packages.ansible_2_1 -A python36Packages.ntfy -A errbot /home/nequi/dev/nixpkgs" failed
```
