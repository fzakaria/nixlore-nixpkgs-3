From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: 2.31.1 -> 2.34
Date: Sat, 25 Apr 2020 17:20:18 +0000
Message-ID: <85951.c619412670@nixpkgs.nixlore.dev>
In-Reply-To: <85951@nixpkgs.nixlore.dev>
References: <85951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85951#issuecomment-619412670
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes the build of `rhash` to fail with the weirdest issue I've seen in Nix so far. I'd appreciate someone with more experience taking a look:
```
❯ nix build -f. --arg overlays '[]' -L rhash
rhash> unpacking sources
rhash> unpacking source archive /nix/store/ljybrllcm43yyabb7dqb768y92zknsmx-source
rhash> cp: setting permissions for 'source': Function not implemented
rhash> do not know how to unpack source archive /nix/store/ljybrllcm43yyabb7dqb768y92zknsmx-source
builder for '/nix/store/sylw6x6r4ph2hdjlzqhfzs4ficy6jxam-rhash-1.3.9.drv' failed with exit code 1; last 4 log lines:
  unpacking sources
  unpacking source archive /nix/store/ljybrllcm43yyabb7dqb768y92zknsmx-source
  cp: setting permissions for 'source': Function not implemented
  do not know how to unpack source archive /nix/store/ljybrllcm43yyabb7dqb768y92zknsmx-source
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/sylw6x6r4ph2hdjlzqhfzs4ficy6jxam-rhash-1.3.9.drv' failed
```
