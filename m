From: "t-monaghan" <t-monaghan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sesh: 2.34.0 -> 2.38.0
Date: Tue, 15 Dec 2026 01:08:34 +0000
Message-ID: <600090.c7719556747@nixpkgs.nixlore.dev>
In-Reply-To: <600090@nixpkgs.nixlore.dev>
References: <600090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600090#issuecomment-7719556747
X-GitHub-Login: t-monaghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215010834.-t5qF7_lzXDmusBNAfc4LQh3fiTVnuaRGQzgWGsvIXU@z>

Sorry, the below is from a build without a sandbox, and it picked up my installation of rex. I'll rerun with a sandboxed build.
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
<pre>sync.(*Once).doSlow(0x100b09a45?, 0x2a325d4a6730?)
	/nix/store/kv03fz2kv2wg3g3829mqrihds313qysg-go-1.27.4/share/go/src/sync/once.go:78 +0xdc
sync.(*Once).Do(0x2a325d1c0b78?, 0x100aaff74?)
	/nix/store/kv03fz2kv2wg3g3829mqrihds313qysg-go-1.27.4/share/go/src/sync/once.go:69 +0x24
sync.OnceValue[...].func1()
	/nix/store/kv03fz2kv2wg3g3829mqrihds313qysg-go-1.27.4/share/go/src/sync/oncefunc.go:58 +0x3c
github.com/joshmedeski/sesh/v2/rex.(*Rex).at(0x2a325d3c93b0, {0x100af8846, 0xb})
	/nix/var/nix/builds/nix-40666-486279154/source/rex/rex.go:126 +0x80
github.com/joshmedeski/sesh/v2/rex.(*Rex).selectSession(0x2a325d3c93b0, {0x0, 0x0}, {0x100af8846?, 0x2a325d466580?})
	/nix/var/nix/builds/nix-40666-486279154/source/rex/rex.go:311 +0x34
github.com/joshmedeski/sesh/v2/rex.(*Rex).SwitchOrAttach(0x100d7f718?, {0x100af8846, 0xb}, {{0x2a325d3c9310, 0x100d4c201}, 0x8, 0x0, {0x6, 0x1000007f0}, {0x0, ...}})
	/nix/var/nix/builds/nix-40666-486279154/source/rex/rex.go:421 +0x34
github.com/joshmedeski/sesh/v2/rex.TestSwitchToRemoteSessionSelectsThroughHostWithAppLabel(0x2a325d3d7208)
	/nix/var/nix/builds/nix-40666-486279154/source/rex/rex_test.go:269 +0x688
testing.tRunner(0x2a325d3d7208, 0x100d7fa88)
	/nix/store/kv03fz2kv2wg3g3829mqrihds313qysg-go-1.27.4/share/go/src/testing/testing.go:2195 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/kv03fz2kv2wg3g3829mqrihds313qysg-go-1.27.4/share/go/src/testing/testing.go:2260 +0x3b8
FAIL	github.com/joshmedeski/sesh/v2/rex	0.779s
FAIL</pre>
