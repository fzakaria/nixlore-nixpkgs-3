From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pycurl tests fail on one machine but work on another
Date: Tue, 04 Jun 2019 14:39:34 +0000
Message-ID: <55945.c498700750@nixpkgs.nixlore.dev>
In-Reply-To: <55945@nixpkgs.nixlore.dev>
References: <55945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55945#issuecomment-498700750
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add a data point: I just ran into a very similar error as well.

```
builder for '/nix/store/bqak29ayz6q0b1civmrr9ayh4ac0kjb5-python3.6-pycurl-7.43.0.2.drv' failed with exit code 1; last 10 log lines:
  test_post_with_null_byte passed 1 out of the required 1 times. Success!
  
  ===End Flaky Test Report===
  =============================== warnings summary ===============================
  tests/setopt_lifecycle_test.py::TestString
    cannot collect test class 'TestString' because it has a __new__ constructor
  
  -- Docs: https://docs.pytest.org/en/latest/warnings.html
  = 1 failed, 375 passed, 9 skipped, 11 deselected, 1 warnings in 33.14 seconds ==
  part1part2
cannot build derivation '/nix/store/9kd78bm5q7v2p00wl8lzwl15pc8birlv-system-config-printer-1.5.11.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pq2jzxviiqzb4hn6yz1risskzlcp44fv-dbus-1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6w7m90x7axwv82rj7dr8dnvw04v61jhz-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2qr5wghm91ykgxlhjdhg705780i1ra71-nixos-system-x270-18.09.2574.a7e559a5504.drv': 1 dependencies couldn't be built
```

Another attempt at rebuilding the exact same configuration, immediately afterwards, worked just fine.
