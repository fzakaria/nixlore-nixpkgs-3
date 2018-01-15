From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fritzconnection: init at 0.6.5
Date: Mon, 15 Jan 2018 09:22:25 +0000
Message-ID: <33878.c357625462@nixpkgs.nixlore.dev>
In-Reply-To: <33878@nixpkgs.nixlore.dev>
References: <33878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33878#issuecomment-357625462
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whithout the `prePatch` block, I get the following error on Python 3:
```
======================================================================
ERROR: test (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: test
Traceback (most recent call last):
  File "/nix/store/4wqa1whb42khic67rv9jgip30nxmaii8-python3-3.6.4/lib/python3.6/unittest/loader.py", line 153, in loadTestsFromName
    module = __import__(module_name)
  File "/tmp/nix-build-python3.6-fritzconnection-0.6.5.drv-0/fritzconnection-0.6.5/fritzconnection/test.py", line 16, in <module>
    from fritzconnection import (
ImportError: cannot import name 'FritzXmlParser'
```
But as it is, building and testing works fine on both, Python 2 and 3.
