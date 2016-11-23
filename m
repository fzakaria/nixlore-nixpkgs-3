From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-wormhole: init at 0.8.1
Date: Wed, 23 Nov 2016 08:24:29 +0000
Message-ID: <20386.c262455830@nixpkgs.nixlore.dev>
In-Reply-To: <20386@nixpkgs.nixlore.dev>
References: <20386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20386#issuecomment-262455830
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests (and thus the build) fails for me:

```
$ nix-build -A magic-wormhole
[...]
wormhole.test.test_transit.Full.test_full
wormhole.test.test_transit.Transit.test_success_direct
===============================================================================
[ERROR]
Traceback (most recent call last):
  File "/nix/store/a8lqlf6afv012rq20s4vl30lnyd1l0sj-magic-wormhole-0.8.1/lib/python2.7/site-packages/wormhole/test/test_transit.py", line 237, in test_listener
    hints, ep = c._build_listener()
  File "/nix/store/a8lqlf6afv012rq20s4vl30lnyd1l0sj-magic-wormhole-0.8.1/lib/python2.7/site-packages/wormhole/transit.py", line 601, in _build_listener
    addresses = ipaddrs.find_addresses()
  File "/nix/store/a8lqlf6afv012rq20s4vl30lnyd1l0sj-magic-wormhole-0.8.1/lib/python2.7/site-packages/wormhole/ipaddrs.py", line 36, in find_addresses
    assert os.path.isabs(pathtotool), pathtotool
exceptions.AssertionError: ifconfig

wormhole.test.test_transit.Listener.test_listener
-------------------------------------------------------------------------------
Ran 171 tests in 9.974s

FAILED (skips=9, failures=1, errors=4, successes=157)
builder for ‘/nix/store/x3409b72mlkxgx267yqlwwfbpz7frwka-magic-wormhole-0.8.1.drv’ failed with exit code 1
error: build of ‘/nix/store/x3409b72mlkxgx267yqlwwfbpz7frwka-magic-wormhole-0.8.1.drv’ failed
```

I'm on commit a6f392abd6c40cc3894dfa3d9a34b88577912ddf with sandboxed builds.
