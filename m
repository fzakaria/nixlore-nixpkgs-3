From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Split up and refactor some NixOS tests
Date: Tue, 01 Mar 2016 00:06:22 +0000
Message-ID: <13585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13585
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This splits a few NixOS tests (namely Chromium, VirtualBox and the networking tests) into several subtests that are exposed via attributes.

The networking tests were already split up but they didn't expose an attribute set of available tests but used a function attribute to specify the resulting test instead.

A new function `callSubTests` in `nixos/release.nix` is now responsible for gathering subtests, which is also used for the `installer` and `boot` tests. The latter is now placed in a `tests.boot.*` namespace rather than "polluting" the `tests` attribute set with its subtest.

I've added a jobset on my Hydra at:

https://headcounter.org/hydra/jobset/aszlig/nixos-tests-splitup

This is a comparison between `nixpkgs` master (at 11327ac849493d90721f9a36e5f98033dbdeea11) and my changes:

https://headcounter.org/hydra/eval/310933?compare=310931

Cc: @edolstra, @wkennington, @bobvanderlinden

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13585
base-commit: 3d382e7f22cc0b61306c191a4cbf120a96986c5c
