From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.magic-wormhole: 0.10.4 -> 0.10.5
Date: Mon, 19 Feb 2018 15:24:56 +0000
Message-ID: <35175.c366724935@nixpkgs.nixlore.dev>
In-Reply-To: <35175@nixpkgs.nixlore.dev>
References: <35175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35175#issuecomment-366724935
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail for me when running `nix-build -A pythonPackages.magic-wormhole` on your branch.
```shell
===============================================================================
[ERROR]
Traceback (most recent call last):
  File "/nix/store/j5c4dbylqxhwphkkcm8ylirdgayfi40n-python2.7-Twisted-17.9.0/lib/python2.7/site-packages/twisted/trial/runner.py", line 508, in loadPackage
    module = modinfo.load()
  File "/nix/store/j5c4dbylqxhwphkkcm8ylirdgayfi40n-python2.7-Twisted-17.9.0/lib/python2.7/site-packages/twisted/python/modules.py", line 392, in load
    return self.pathEntry.pythonPath.moduleLoader(self.name)
  File "/nix/store/j5c4dbylqxhwphkkcm8ylirdgayfi40n-python2.7-Twisted-17.9.0/lib/python2.7/site-packages/twisted/python/reflect.py", line 308, in namedAny
    topLevelPackage = _importAndCheckStack(trialname)
  File "/nix/store/j5c4dbylqxhwphkkcm8ylirdgayfi40n-python2.7-Twisted-17.9.0/lib/python2.7/site-packages/twisted/python/reflect.py", line 255, in _importAndCheckStack
    reraise(excValue, excTraceback)
  File "/nix/store/i5sixyl4anhbrxnl4bv2z7y1bhlddihp-python2.7-magic-wormhole-0.10.4/lib/python2.7/site-packages/wormhole/test/test_args.py", line 6, in <module>
    from .common import config
  File "/nix/store/i5sixyl4anhbrxnl4bv2z7y1bhlddihp-python2.7-magic-wormhole-0.10.4/lib/python2.7/site-packages/wormhole/test/common.py", line 10, in <module>
    from wormhole_transit_relay.transit_server import Transit
exceptions.ImportError: No module named wormhole_transit_relay.transit_server

wormhole.test.test_args
===============================================================================
[ERROR]
Traceback (most recent call last):
  File "/nix/store/j5c4dbylqxhwphkkcm8ylirdgayfi40n-python2.7-Twisted-17.9.0/lib/python2.7/site-packages/twisted/trial/runner.py", line 508, in loadPackage
    module = modinfo.load()
  File "/nix/store/j5c4dbylqxhwphkkcm8ylirdgayfi40n-python2.7-Twisted-17.9.0/lib/python2.7/site-packages/twisted/python/modules.py", line 392, in load
    return self.pathEntry.pythonPath.moduleLoader(self.name)
  File "/nix/store/j5c4dbylqxhwphkkcm8ylirdgayfi40n-python2.7-Twisted-17.9.0/lib/python2.7/site-packages/twisted/python/reflect.py", line 308, in namedAny
    topLevelPackage = _importAndCheckStack(trialname)
  File "/nix/store/j5c4dbylqxhwphkkcm8ylirdgayfi40n-python2.7-Twisted-17.9.0/lib/python2.7/site-packages/twisted/python/reflect.py", line 255, in _importAndCheckStack
    reraise(excValue, excTraceback)
  File "/nix/store/i5sixyl4anhbrxnl4bv2z7y1bhlddihp-python2.7-magic-wormhole-0.10.4/lib/python2.7/site-packages/wormhole/test/test_cli.py", line 15, in <module>
    from .common import ServerBase, config
  File "/nix/store/i5sixyl4anhbrxnl4bv2z7y1bhlddihp-python2.7-magic-wormhole-0.10.4/lib/python2.7/site-packages/wormhole/test/common.py", line 10, in <module>
    from wormhole_transit_relay.transit_server import Transit
exceptions.ImportError: No module named wormhole_transit_relay.transit_server

wormhole.test.test_cli
===============================================================================
[ERROR]
Traceback (most recent call last):
  File "/nix/store/j5c4dbylqxhwphkkcm8ylirdgayfi40n-python2.7-Twisted-17.9.0/lib/python2.7/site-packages/twisted/trial/runner.py", line 508, in loadPackage
    module = modinfo.load()
  File "/nix/store/j5c4dbylqxhwphkkcm8ylirdgayfi40n-python2.7-Twisted-17.9.0/lib/python2.7/site-packages/twisted/python/modules.py", line 392, in load
    return self.pathEntry.pythonPath.moduleLoader(self.name)
  File "/nix/store/j5c4dbylqxhwphkkcm8ylirdgayfi40n-python2.7-Twisted-17.9.0/lib/python2.7/site-packages/twisted/python/reflect.py", line 308, in namedAny
    topLevelPackage = _importAndCheckStack(trialname)
  File "/nix/store/j5c4dbylqxhwphkkcm8ylirdgayfi40n-python2.7-Twisted-17.9.0/lib/python2.7/site-packages/twisted/python/reflect.py", line 255, in _importAndCheckStack
    reraise(excValue, excTraceback)
  File "/nix/store/i5sixyl4anhbrxnl4bv2z7y1bhlddihp-python2.7-magic-wormhole-0.10.4/lib/python2.7/site-packages/wormhole/test/test_server.py", line 9, in <module>
    from .common import ServerBase
  File "/nix/store/i5sixyl4anhbrxnl4bv2z7y1bhlddihp-python2.7-magic-wormhole-0.10.4/lib/python2.7/site-packages/wormhole/test/common.py", line 10, in <module>
    from wormhole_transit_relay.transit_server import Transit
exceptions.ImportError: No module named wormhole_transit_relay.transit_server

wormhole.test.test_server
===============================================================================
[ERROR]
Traceback (most recent call last):
  File "/nix/store/j5c4dbylqxhwphkkcm8ylirdgayfi40n-python2.7-Twisted-17.9.0/lib/python2.7/site-packages/twisted/trial/runner.py", line 508, in loadPackage
    module = modinfo.load()
  File "/nix/store/j5c4dbylqxhwphkkcm8ylirdgayfi40n-python2.7-Twisted-17.9.0/lib/python2.7/site-packages/twisted/python/modules.py", line 392, in load
    return self.pathEntry.pythonPath.moduleLoader(self.name)
  File "/nix/store/j5c4dbylqxhwphkkcm8ylirdgayfi40n-python2.7-Twisted-17.9.0/lib/python2.7/site-packages/twisted/python/reflect.py", line 308, in namedAny
    topLevelPackage = _importAndCheckStack(trialname)
  File "/nix/store/j5c4dbylqxhwphkkcm8ylirdgayfi40n-python2.7-Twisted-17.9.0/lib/python2.7/site-packages/twisted/python/reflect.py", line 255, in _importAndCheckStack
    reraise(excValue, excTraceback)
  File "/nix/store/i5sixyl4anhbrxnl4bv2z7y1bhlddihp-python2.7-magic-wormhole-0.10.4/lib/python2.7/site-packages/wormhole/test/test_transit.py", line 13, in <module>
    from wormhole_transit_relay import transit_server
exceptions.ImportError: No module named wormhole_transit_relay

wormhole.test.test_transit
===============================================================================
[ERROR]
Traceback (most recent call last):
  File "/nix/store/j5c4dbylqxhwphkkcm8ylirdgayfi40n-python2.7-Twisted-17.9.0/lib/python2.7/site-packages/twisted/trial/runner.py", line 508, in loadPackage
    module = modinfo.load()
  File "/nix/store/j5c4dbylqxhwphkkcm8ylirdgayfi40n-python2.7-Twisted-17.9.0/lib/python2.7/site-packages/twisted/python/modules.py", line 392, in load
    return self.pathEntry.pythonPath.moduleLoader(self.name)
  File "/nix/store/j5c4dbylqxhwphkkcm8ylirdgayfi40n-python2.7-Twisted-17.9.0/lib/python2.7/site-packages/twisted/python/reflect.py", line 308, in namedAny
    topLevelPackage = _importAndCheckStack(trialname)
  File "/nix/store/j5c4dbylqxhwphkkcm8ylirdgayfi40n-python2.7-Twisted-17.9.0/lib/python2.7/site-packages/twisted/python/reflect.py", line 255, in _importAndCheckStack
    reraise(excValue, excTraceback)
  File "/nix/store/i5sixyl4anhbrxnl4bv2z7y1bhlddihp-python2.7-magic-wormhole-0.10.4/lib/python2.7/site-packages/wormhole/test/test_wormhole.py", line 8, in <module>
    from .common import ServerBase, poll_until, pause_one_tick
  File "/nix/store/i5sixyl4anhbrxnl4bv2z7y1bhlddihp-python2.7-magic-wormhole-0.10.4/lib/python2.7/site-packages/wormhole/test/common.py", line 10, in <module>
    from wormhole_transit_relay.transit_server import Transit
exceptions.ImportError: No module named wormhole_transit_relay.transit_server

wormhole.test.test_wormhole
===============================================================================
[ERROR]
Traceback (most recent call last):
  File "/nix/store/j5c4dbylqxhwphkkcm8ylirdgayfi40n-python2.7-Twisted-17.9.0/lib/python2.7/site-packages/twisted/trial/runner.py", line 508, in loadPackage
    module = modinfo.load()
  File "/nix/store/j5c4dbylqxhwphkkcm8ylirdgayfi40n-python2.7-Twisted-17.9.0/lib/python2.7/site-packages/twisted/python/modules.py", line 392, in load
    return self.pathEntry.pythonPath.moduleLoader(self.name)
  File "/nix/store/j5c4dbylqxhwphkkcm8ylirdgayfi40n-python2.7-Twisted-17.9.0/lib/python2.7/site-packages/twisted/python/reflect.py", line 308, in namedAny
    topLevelPackage = _importAndCheckStack(trialname)
  File "/nix/store/j5c4dbylqxhwphkkcm8ylirdgayfi40n-python2.7-Twisted-17.9.0/lib/python2.7/site-packages/twisted/python/reflect.py", line 255, in _importAndCheckStack
    reraise(excValue, excTraceback)
  File "/nix/store/i5sixyl4anhbrxnl4bv2z7y1bhlddihp-python2.7-magic-wormhole-0.10.4/lib/python2.7/site-packages/wormhole/test/test_xfer_util.py", line 5, in <module>
    from .common import ServerBase
  File "/nix/store/i5sixyl4anhbrxnl4bv2z7y1bhlddihp-python2.7-magic-wormhole-0.10.4/lib/python2.7/site-packages/wormhole/test/common.py", line 10, in <module>
    from wormhole_transit_relay.transit_server import Transit
exceptions.ImportError: No module named wormhole_transit_relay.transit_server

wormhole.test.test_xfer_util
-------------------------------------------------------------------------------
Ran 115 tests in 1.385s

FAILED (errors=6, successes=109)
builder for ‘/nix/store/xqrjsyd8sifz537688ha22zfdak6bgjn-python2.7-magic-wormhole-0.10.4.drv’ failed with exit code 1
error: build of ‘/nix/store/xqrjsyd8sifz537688ha22zfdak6bgjn-python2.7-magic-wormhole-0.10.4.drv’ failed
```
