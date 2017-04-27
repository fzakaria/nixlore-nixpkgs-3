From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] grsecurity: discontinue support
Date: Thu, 27 Apr 2017 18:56:45 +0000
Message-ID: <25277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25277
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has decided to make -testing patches private, effectively ceasing free support for grsecurity/PaX [1].  Consequently, we can no longer responsibly support grsecurity on NixOS.

As a first step turn the patch & kernel expressions into errors. It's unclear whether we might want to prune all grsec/PaX stuff from the tree --- the infrastructure might be useful to users wishing to build
NixOS against grsec patches they've paid for. OTOH, I certainly cannot support that use-case so bit-rot is a real concern.

[1]: https://grsecurity.net/passing_the_baton.php

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25277
base-commit: 14adea91566019549f33392d4710d9babd0108d7
