From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xonsh 0.3.2 -> 0.3.4 and pygment
Date: Sun, 19 Jun 2016 22:34:19 +0000
Message-ID: <16350.c227024552@nixpkgs.nixlore.dev>
In-Reply-To: <16350@nixpkgs.nixlore.dev>
References: <16350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16350#issuecomment-227024552
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like some tests are failing:
```
======================================================================
ERROR: magic (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: magic
Traceback (most recent call last):
  File "/nix/store/w9gwivwr7ih57b4y1dfhv64xy316p5qn-python3-3.5.1/lib/python3.5/unittest/loader.py", line 153, in loadTestsFromName
    module = __import__(module_name)
  File "/tmp/nix-build-python3.5-mycli-1.6.0.drv-0/mycli-v1.6.0-src/mycli/magic.py", line 2, in <module>
    import sql.parse
ImportError: No module named 'sql'


======================================================================
ERROR: ordereddict (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: ordereddict
Traceback (most recent call last):
  File "/nix/store/w9gwivwr7ih57b4y1dfhv64xy316p5qn-python3-3.5.1/lib/python3.5/unittest/loader.py", line 153, in loadTestsFromName
    module = __import__(module_name)
  File "/tmp/nix-build-python3.5-mycli-1.6.0.drv-0/mycli-v1.6.0-src/mycli/packages/ordereddict.py", line 23, in <module>
    from UserDict import DictMixin
ImportError: No module named 'UserDict'
```
