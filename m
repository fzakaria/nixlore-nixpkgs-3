From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rename StartLimitInterval to StartLimitIntervalSec for all systemd services
Date: Thu, 30 Aug 2018 13:49:35 +0000
Message-ID: <45785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45785
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/systemd/systemd/issues/4826#issuecomment-264890288:

> See https://www.freedesktop.org/software/systemd/man/systemd.unit.html#StartLimitIntervalSec=.
(Note: the setting was renamed to have the "Sec" suffix in systemd-230.)

There are 20 remaining occurrences of the old `StartLimitInterval` in nixpkgs services:

```
git grep 'StartLimitIntervalSec' 74495e4f3afe5f5467dce80842105e9b841a8c91 | wc -l
1

git grep 'StartLimitInterval' 74495e4f3afe5f5467dce80842105e9b841a8c91 | wc -l
21
```

---

**Update** from https://github.com/NixOS/nixpkgs/issues/45786#issuecomment-440088882:

* [x] We should probably also try and make usage of `StartLimitInterval` in the old section emit a warning when it's used, as having it in the new section has [benefits](https://github.com/NixOS/nixpkgs/issues/45786#issuecomment-440091879)
  * deprecation warning implemented in PR #97512

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45785
