From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: earlyoom service: Cannot configure second part of -m/-s parameters
Date: Fri, 27 Mar 2020 15:39:02 +0000
Message-ID: <83504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83504
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `earlyoom` module requires `type = int`:

https://github.com/NixOS/nixpkgs/blob/7401afc428799acb19f72028d0914092a978c909/nixos/modules/services/system/earlyoom.nix#L20-L29

but in fact it can be given [docs](https://github.com/rfjakob/earlyoom/tree/137a6e43ac80b57b46426346b79a0dffee173c82#command-line-options)

```
  -m PERCENT[,KILL_PERCENT] set available memory minimum to PERCENT of total
                            (default 10 %).
                            earlyoom sends SIGTERM once below PERCENT, then
                            SIGKILL once below KILL_PERCENT (default PERCENT/2).
  -s PERCENT[,KILL_PERCENT] set free swap minimum to PERCENT of total (default
                            10 %).
                            Note: both memory and swap must be below minimum for
                            earlyoom to act.
```

so e.g. `-m 10,5` to configure `KILL_PERCENT`.

That means the `KILL_PERCENT` setting is currently not configurable in NixOS.

It is very important to configure it, because as written:

> both memory and swap must be below minimum for earlyoom to act.

That means earlyoom will only start terminating processes after a large amount of swap is full, which can take forever to happen, thus defeating a major point of earlyoom. (You can work around that by completely disabling swap, but then you can't suspend-to-disk either.)

Even if you set `freeSwapThreshold = 100`, that will translate to to `-s 100,50` by default, so that's 50% of swap filled!

This is why we need to allow the user to configure `KILL_PERCENT`, so that they can set it to an impactful value like `-s 100,100`.

We will have to change away from `type = int`, probably to accept both `int` and `string` for backwards compatibility.

### Steps to reproduce

Set up `earlyoom` with swap, run out of memory, see your system freeze.

## Technical details

19.09 (same for current `master`).

---

CC @wedens @ljli as past contributors.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83504
