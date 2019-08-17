From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Sat, 17 Aug 2019 14:19:00 +0000
Message-ID: <43795.c522241247@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-522241247
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have made a new release with various improvements:

https://github.com/nh2/static-haskell-nix/releases/tag/2019-08-17

Key **changelog** points are (also linking various `nixpkgs` fixes I've landed with the help of others):

---

Upgrade to latest `nixpkgs` `master`.

From https://github.com/nh2/static-haskell-nix/issues/6#issuecomment-521377254, problems I encountered and dealt with:

* [x] `krb5` / `curl` linking woes
  * [x] `fetchurl` not being overridable: https://github.com/NixOS/nixpkgs/pull/66503
  * [x] `fetchurl` hard-enabling `libkrb5` support for `curl`: https://github.com/NixOS/nixpkgs/pull/66506
  * also fixes https://github.com/nh2/static-haskell-nix/issues/46
* [x] `zlib` confusion: https://github.com/NixOS/nixpkgs/pull/66486
* [x] inability to build both `.a` and `.so` for `zlib`: https://github.com/NixOS/nixpkgs/pull/66490
* [x] `fontforge` inexplicably failing when it seemed to have worked before and on `cache.nixos.org` (was a fixed-output bug): https://github.com/NixOS/nixpkgs/issues/66598
* [x] fixing `fontforge` by correcting old dumb mistake I had made in my python-fixing overlay: https://github.com/nh2/static-haskell-nix/commit/1a6268267511c13e67a33c7f740377193a788371
* [x] Update `stack2nix` to handle `stack2nix-output.nix: commitBuffer: invalid argument (invalid character)` error like https://github.com/channable/vaultenv/issues/43#issuecomment-521814750
* [x] Pin `stack2nix` to older version because it can't compile against Stack >= 2.0
* [x] Ensure everything builds on CI: https://buildkite.com/nh2/static-haskell-nix/builds/66

Extra abilities unlocked:

* [x] Remove need for zlib hardcode: https://github.com/nh2/static-haskell-nix/commit/4521a448dda7a613e29d3bcd8e725c96202c5728

We also now build `stack` vai `stack2nix` on CI for a big-sized test of the stack2nix integration.
