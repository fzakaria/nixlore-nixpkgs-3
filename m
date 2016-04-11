From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: A sensible config.cache in our stdenv to speed up autoconf builds?
Date: Mon, 11 Apr 2016 01:14:01 +0000
Message-ID: <14586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14586
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

All `autoconf` builds have a slow, non-parallelizable step at the beginning where every single build tries to rederive from scratch whether our word size is 4 bytes or 8, and so on. That step can take anywhere from a few seconds to over a minute, and is repeated once for most traditional unix tool builds.

[Sabotage Linux](http://sabotage.tech/) has a [config.cache](https://raw.githubusercontent.com/sabotage-linux/sabotage/master/KEEP/config.cache) which was added in https://github.com/sabotage-linux/sabotage/commit/2910ab64868b3787c2444ca77034125e66988611, they use in their build system to skip many of those checks, and I was wondering if we could use something similar in nixpkgs. Perhaps there's a way we could generate it once when we build a `stdenv`, and then have all builds reuse it?
### Steps to reproduce

Run any build.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14586
