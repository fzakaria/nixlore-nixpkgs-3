From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Mon, 09 Jul 2018 11:54:59 +0000
Message-ID: <41340.c403453874@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-403453874
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've dug deeper into the issue and it has been progressingly getting worse with cross-compilation fixes. I've been running following command to count how many time a dependency shows itself as a linker argument:

```
nix-shell -A haskellPackages.memory --run "env |grep NIX_LDFLAGS|grep -o -w basement |wc -w " .
```
- e02a9ba367093703dba8f48c2f9400ee2143651c (17.03 release at Feb 25): 1 time
- 2a5688574c5c5d9797f4b010325f799910b42af6 (18.03 release at Jul 8): 2 times
- a8e867f9905 (13 Jun): 3 times
- 1511a45ba65e502e210306969f4a001241911f40 (15 Jun) 6 times
- cac85f68122b1ffd77bc15c1b8eef9ec328693bf (Jul 9): 6 times, 9 times in NIX_BUILD_LDFLAGS
- cac85f68122b1ffd77bc15c1b8eef9ec328693bf (Jul 9 with strictDeps=true): 3 times, 0 times in NIX_BUILD_LDFLAGS
