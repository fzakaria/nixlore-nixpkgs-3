From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Joker is broken in nixos-19.09
Date: Wed, 13 Nov 2019 11:21:31 +0000
Message-ID: <73305.c553359978@nixpkgs.nixlore.dev>
In-Reply-To: <73305@nixpkgs.nixlore.dev>
References: <73305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73305#issuecomment-553359978
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce on NixOS unstable.

```
panic: runtime error: slice bounds out of range [:8] with capacity 0

goroutine 1 [running]:
github.com/candid82/joker/core.extractInt(...)
	/build/source/core/pack.go:199
github.com/candid82/joker/core.UnpackHeader(0x0, 0x0, 0x0, 0xc00011c540, 0xc0000da300, 0x0, 0x60, 0xc000123d38)
	/build/source/core/pack.go:102 +0x7dd
github.com/candid82/joker/core.processData(0x0, 0x0, 0x0)
	/build/source/core/procs.go:1682 +0xf1
github.com/candid82/joker/core.ProcessCoreData(...)
	/build/source/core/procs.go:1692
main.main()
	/build/source/main.go:593 +0x2cc
```
