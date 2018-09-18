From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Validate meta.outputsToInstall
Date: Tue, 18 Sep 2018 14:59:32 +0000
Message-ID: <46834.c422428912@nixpkgs.nixlore.dev>
In-Reply-To: <46834@nixpkgs.nixlore.dev>
References: <46834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46834#issuecomment-422428912
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this branch:

```
grahamc@Morbo> for i in `seq 1 10`; do time  nix-env -qa --json --file .  > /dev/null; done
nix-env -qa --json --file . > /dev/null  6.14s user 0.38s system 100% cpu 6.510 total
nix-env -qa --json --file . > /dev/null  6.09s user 0.38s system 100% cpu 6.465 total
nix-env -qa --json --file . > /dev/null  6.08s user 0.36s system 100% cpu 6.446 total
nix-env -qa --json --file . > /dev/null  6.10s user 0.40s system 100% cpu 6.501 total
nix-env -qa --json --file . > /dev/null  6.17s user 0.41s system 100% cpu 6.579 total
nix-env -qa --json --file . > /dev/null  6.03s user 0.43s system 100% cpu 6.454 total
nix-env -qa --json --file . > /dev/null  6.05s user 0.39s system 100% cpu 6.426 total
nix-env -qa --json --file . > /dev/null  6.06s user 0.39s system 100% cpu 6.445 total
nix-env -qa --json --file . > /dev/null  6.12s user 0.36s system 100% cpu 6.471 total
nix-env -qa --json --file . > /dev/null  6.15s user 0.39s system 100% cpu 6.538 total
```

master:
```
grahamc@Morbo> for i in `seq 1 10`; do time  nix-env -qa --json --file .  > /dev/null; done
nix-env -qa --json --file . > /dev/null  7.16s user 0.46s system 99% cpu 7.618 total
nix-env -qa --json --file . > /dev/null  6.42s user 0.38s system 100% cpu 6.795 total
nix-env -qa --json --file . > /dev/null  6.14s user 0.37s system 100% cpu 6.507 total
nix-env -qa --json --file . > /dev/null  6.06s user 0.39s system 100% cpu 6.442 total
nix-env -qa --json --file . > /dev/null  6.11s user 0.38s system 100% cpu 6.489 total
nix-env -qa --json --file . > /dev/null  6.08s user 0.36s system 100% cpu 6.442 total
nix-env -qa --json --file . > /dev/null  6.12s user 0.39s system 100% cpu 6.508 total
nix-env -qa --json --file . > /dev/null  6.03s user 0.38s system 100% cpu 6.403 total
nix-env -qa --json --file . > /dev/null  6.07s user 0.39s system 100% cpu 6.456 total
nix-env -qa --json --file . > /dev/null  6.07s user 0.37s system 100% cpu 6.432 total
```
