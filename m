From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg22: reproducible build
Date: Mon, 18 May 2020 18:44:26 +0000
Message-ID: <87908.c630368684@nixpkgs.nixlore.dev>
In-Reply-To: <87908@nixpkgs.nixlore.dev>
References: <87908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87908#issuecomment-630368684
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reproduced `sha256-XHquyKgPcDEANtboM/rSyY2pCdYigI+eyHoxeFUmMJw=` with [e0c1fad](https://github.com/NixOS/nixpkgs/commit/e0c1fadbda592381856ce9a7714eea27f9fbc23e).

Which is correct and doesn't help. :) We got both fooled and simply computed the hash of the symlink. Quick confirmation:
```
../foo1:
lrwxrwxrwx 1 xxx users 6 18. Mai 20:33 result -> ./test
-rw-r--r-- 1 xxx users 4 18. Mai 20:33 test

../foo2:
lrwxrwxrwx 1 xxx users 6 18. Mai 20:34 result -> ./test
-rw-r--r-- 1 xxx users 4 18. Mai 20:33 test

[/tmp/foo2]$ nix hash-path result
sha256-I/i001eIYWHT088PoPGOW0yXbAbEjLz3rxWwBrbWBmo=

[/tmp/foo2]$ cd ../foo1nix hash-path /nix/store/6xy2vh6z6ssajs0bw6dhxwm676y6dsq1-gnupg-2.2.19
sha256-i7fvywV7zXgifoIgnOnn0PH38LBWjj3X+Xkzvt7+kxM=

[/tmp/foo1]$ nix hash-path result
sha256-I/i001eIYWHT088PoPGOW0yXbAbEjLz3rxWwBrbWBmo=

[/tmp/foo1]$ cat test ../foo2/test
foo
bar
```

So what actually needs verifying is
```
nix hash-path /nix/store/6xy2vh6z6ssajs0bw6dhxwm676y6dsq1-gnupg-2.2.19
sha256-i7fvywV7zXgifoIgnOnn0PH38LBWjj3X+Xkzvt7+kxM=
```
which I can confirm for two builds on different days and on different machines.
@emilazy Can you confirm, too?
