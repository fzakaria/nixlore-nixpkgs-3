From: "t-monaghan" <t-monaghan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sesh: 2.34.0 -> 2.37.0
Date: Tue, 15 Dec 2026 02:38:54 +0000
Message-ID: <600090.c7721372462@nixpkgs.nixlore.dev>
In-Reply-To: <600090@nixpkgs.nixlore.dev>
References: <600090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600090#issuecomment-7721372462
X-GitHub-Login: t-monaghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600090`
Commit: `d2664bf502d8b355120f24d5ff85a0d5d4190782`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- sesh

---

sesh
<pre>sync.(*Once).doSlow(0x102a19a45?, 0x705cd99a2460?)
	/nix/store/kv03fz2kv2wg3g3829mqrihds313qysg-go-1.27.4/share/go/src/sync/once.go:78 +0xdc
sync.(*Once).Do(0x705cd9718b78?, 0x1029bff74?)
	/nix/store/kv03fz2kv2wg3g3829mqrihds313qysg-go-1.27.4/share/go/src/sync/once.go:69 +0x24
sync.OnceValue[...].func1()
	/nix/store/kv03fz2kv2wg3g3829mqrihds313qysg-go-1.27.4/share/go/src/sync/oncefunc.go:58 +0x3c
github.com/joshmedeski/sesh/v2/rex.(*Rex).at(0x705cd98c73b0, {0x102a08846, 0xb})
	/nix/var/nix/builds/nix-13401-1144595372/source/rex/rex.go:126 +0x80
github.com/joshmedeski/sesh/v2/rex.(*Rex).selectSession(0x705cd98c73b0, {0x0, 0x0}, {0x102a08846?, 0x705cd9960580?})
	/nix/var/nix/builds/nix-13401-1144595372/source/rex/rex.go:311 +0x34
github.com/joshmedeski/sesh/v2/rex.(*Rex).SwitchOrAttach(0x102c8f718?, {0x102a08846, 0xb}, {{0x705cd98c7310, 0x102c5c201}, 0x8, 0x0, {0x6, 0x1000007f0}, {0x0, ...}})
	/nix/var/nix/builds/nix-13401-1144595372/source/rex/rex.go:421 +0x34
github.com/joshmedeski/sesh/v2/rex.TestSwitchToRemoteSessionSelectsThroughHostWithAppLabel(0x705cd98d3208)
	/nix/var/nix/builds/nix-13401-1144595372/source/rex/rex_test.go:269 +0x688
testing.tRunner(0x705cd98d3208, 0x102c8fa88)
	/nix/store/kv03fz2kv2wg3g3829mqrihds313qysg-go-1.27.4/share/go/src/testing/testing.go:2195 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/kv03fz2kv2wg3g3829mqrihds313qysg-go-1.27.4/share/go/src/testing/testing.go:2260 +0x3b8
FAIL	github.com/joshmedeski/sesh/v2/rex	0.797s
FAIL</pre>
