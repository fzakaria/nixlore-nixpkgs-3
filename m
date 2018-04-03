From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] lib/debug.nix overhaul
Date: Tue, 03 Apr 2018 07:00:42 +0000
Message-ID: <38368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38368
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `debug` module is very useful for day-to-day nix programming, but hasn’t seen a lot of care and aquired quite a lot of cruft.

Main changes:
* add `*Val*Fn` group of functions
* remove deprecated `strict` function
* deprecate the `showVal` group of functions because `traceSeqN` should be strictly more general
* deprecate the `Xml`-group of functions, because they are mostly trivial and/or overly specific
* deprecate `traceValIfNot` and `addErrorContextToAttrs`
* document the module and tracing functions

More detailed reasoning is included in each commit description.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38368
base-commit: fddb1457b04e6c5700c6a30cbf349c0511bdb62d
