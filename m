From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] salt: 2019.2.0 -> 2019.2.4
Date: Sun, 03 May 2020 19:43:35 +0000
Message-ID: <86653.c623169474@nixpkgs.nixlore.dev>
In-Reply-To: <86653@nixpkgs.nixlore.dev>
References: <86653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86653#issuecomment-623169474
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and is executable.

```
❯ nixpkgs-review pr 86653
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs release-20.03:refs/nixpkgs-review/0 pull/86653/head:refs/nixpkgs-review/1
remote: Enumerating objects: 5, done.
remote: Counting objects: 100% (5/5), done.
remote: Total 7 (delta 5), reused 5 (delta 5), pack-reused 2
Unpacking objects: 100% (7/7), 1.59 KiB | 813.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
 + af62dc53559...236016c356e release-20.03        -> refs/nixpkgs-review/0  (forced update)
 + 435713eac22...b5a4c50e31b refs/pull/86653/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/hexa/.cache/nixpkgs-review/pr-86653/nixpkgs 236016c356e3d4058188999fb69160a7ff8cb671
Preparing worktree (detached HEAD 236016c356e)
Updating files: 100% (21009/21009), done.
HEAD is now at 236016c356e wireguard-compat: 1.0.20200426 -> 1.0.20200429
$ git merge --no-commit b5a4c50e31b27a041f992acb3c87aae510fa736d
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/hexa/.cache/nixpkgs-review/pr-86653/build.nix
[4 built, 81 copied (350.9 MiB), 66.8 MiB DL]
https://github.com/NixOS/nixpkgs/pull/86653
1 package built:
salt

$ nix-shell /home/hexa/.cache/nixpkgs-review/pr-86653/shell.nix
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/0rbnlnd1pvlpii8p72ybvvg672j2wc2f-bash-interactive-4.4-p23-dev
copying path '/nix/store/0rbnlnd1pvlpii8p72ybvvg672j2wc2f-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...

[nix-shell:~/.cache/nixpkgs-review/pr-86653]$ ./results/salt/bin/salt-master --version
/nix/store/mpv6p517jc6zwa062j7ib0fzqykp5vkh-salt-2019.2.4/lib/python2.7/site-packages/salt/scripts.py:102: DeprecationWarning: Python 2.7 will reach the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 won't be maintained after that date.  Salt will drop support for Python 2.7 in the Sodium release or later.
salt-master 2019.2.4 (Fluorine)
```
