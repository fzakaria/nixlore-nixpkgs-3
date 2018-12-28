From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Switch default linux package to the new LTS, 4.19
Date: Fri, 28 Dec 2018 20:39:07 +0000
Message-ID: <52863.c450423498@nixpkgs.nixlore.dev>
In-Reply-To: <52863@nixpkgs.nixlore.dev>
References: <52863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52863#issuecomment-450423498
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aah, right, this *indeed* breaks the test, but it breaks all tests.

```
server# switch_root: can't execute '/nix/store/qy8hmypwnk43i7idrp50qsgjdgm25rgy-nixos-system-server-19.03.git.52cf2dd/init': Operation not permitted
```

Thus this commit is *broken* and not *failing*; no tests will succeed without the patch introduced in #52942.

See also: https://github.com/NixOS/nixpkgs/issues/48828#issuecomment-445208626

When on de86af48faa03a824917ac90f4776481c7ce9e54 the test succeeds here [(log)](https://gist.github.com/4675173f1fef04250e459bcf77c2a0da).
