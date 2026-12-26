From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librecad: 2.2.1.6 -> 2.2.1.7
Date: Sat, 26 Dec 2026 16:02:58 +0000
Message-ID: <607443.c8097279512@nixpkgs.nixlore.dev>
In-Reply-To: <607443@nixpkgs.nixlore.dev>
References: <607443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607443#issuecomment-8097279512
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607443`
Commit: `cd29c7929093d90ce1b60b55b0cf015856a015e2`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- python314Packages.pystrich

  ✅ 5 packages built:

- librecad
- python314Packages.ezdxf
- meerk40t
- python315Packages.ezdxf
- openmotor

---

python314Packages.pystrich
<pre>  |      865,
  |      True),
  | )
  | Unreliable test timings! On an initial run, this test took 3445.41ms, which exceeded the deadline of 2000.00ms, but on a subsequent run it took 24.88 ms, which did not. If you expect this sort of variability in your test timings, consider turning deadlines off for this test by setting deadline=None.
  |
  | You can reproduce this test case by temporarily adding @reproduce_failure(&#x27;6.168.1&#x27;, b&#x27;AEFmQf5BAQ==&#x27;) as a decorator on your test function
  +-+---------------- 1 ----------------
    | Traceback (most recent call last):
    |   File &quot;/nix/var/nix/builds/nix-52636-3897420688/source/tests/pdf417/test_roundtrip.py&quot;, line 201, in test_property_roundtrip_capacity_boundaries
    |     @settings(
    |
    |   File &quot;/nix/store/577zwq5f5sw3l82z4nznnf12gv9b0m9h-python3.14-hypothesis-6.168.1/lib/python3.14/site-packages/hypothesis/core.py&quot;, line 1050, in test
    |     raise DeadlineExceeded(
    |         datetime.timedelta(seconds=runtime), self.settings.deadline
    |     )
    | hypothesis.errors.DeadlineExceeded: Test took 3445.41ms, which exceeds the deadline of 2000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.
    +------------------------------------
=========================== short test summary info ============================
FAILED tests/pdf417/test_roundtrip.py::test_property_roundtrip_capacity_boundaries - DeadlineExceeded(&#x27;Test took 3445.41ms, which exceeds the deadline of 2000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.&#x27;) [single exception in FlakyFailure]
================== 1 failed, 1624 passed in 64.28s (0:01:04) ===================</pre>
