From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino: 1.8.9 -> 1.8.12
Date: Mon, 11 May 2020 20:05:46 +0000
Message-ID: <87614.c626929530@nixpkgs.nixlore.dev>
In-Reply-To: <87614@nixpkgs.nixlore.dev>
References: <87614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87614#issuecomment-626929530
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 @prusnak thanks a lot for picking up where I left off... I would not have made it that far as fast. I am testing at the moment your changes

Edit: I could only test arduino command and it works as expected.
`
```
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/87614/head:refs/nixpkgs-review/1
remote: Enumerating objects: 707, done.
remote: Counting objects: 100% (707/707), done.
remote: Compressing objects: 100% (20/20), done.
remote: Total 1092 (delta 698), reused 689 (delta 687), pack-reused 385
Receiving objects: 100% (1092/1092), 585.88 KiB | 1.02 MiB/s, done.
Resolving deltas: 100% (805/805), completed with 306 local objects.
From https://github.com/NixOS/nixpkgs
   3d92964d2a4..33a756f431c  master               -> refs/nixpkgs-review/0
 + f9499ce5729...b326d4b5ab1 refs/pull/87614/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /root/.cache/nixpkgs-review/pr-87614/nixpkgs 33a756f431c2bae404d1ebbe2bf457405d813566
Preparing worktree (detached HEAD 33a756f431c)
Updating files: 100% (21687/21687), done.
HEAD is now at 33a756f431c ocamlPackages.lablgtk3: 3.0.beta6 -> 3.1.0
$ nix-env -f /root/.cache/nixpkgs-review/pr-87614/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit b326d4b5ab1316e3b8cd8df79970c84ebfc6cae9
Automatic merge went well; stopped before committing as requested
$ nix-env -f /root/.cache/nixpkgs-review/pr-87614/nixpkgs -qaP --xml --out-path --show-trace --meta
5 packages updated:
arduino (1.8.9 → 1.8.12) arduino-core (1.8.9 → 1.8.12) arduino-core (1.8.9 → 1.8.12) ino teensyduino (1.8.9 → 1.8.12)

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /root/.cache/nixpkgs-review/pr-87614/build.nix
[3/4/12 built, 0.0 MiB DL] building avr-gcc-7.3.0-atmel3.6.1-arduino5-x86_64-pc-[3/4/12 built, 0.0 MiB DL] building avr-gcc-7.3.0-atmel3.6.1-arduino5-x86_64-pc-[12 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/87614
4 packages built:
arduino arduino-core ino teensyduino

````
