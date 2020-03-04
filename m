From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.stem: 1.7.1 -> 1.8.0
Date: Wed, 04 Mar 2020 10:04:21 +0000
Message-ID: <81679.c594430634@nixpkgs.nixlore.dev>
In-Reply-To: <81679@nixpkgs.nixlore.dev>
References: <81679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81679#issuecomment-594430634
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[cole@xeep:~/code/nixpkgs-stem]$ nix-review rev HEAD
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/cole/.cache/nixpkgs-review/rev-f539a47dabe6fd614179ee7df12d596bdab1dff9-1/nixpkgs 7aa084521b34efd71e9b17728f605011a1565a36
Preparing worktree (detached HEAD 7aa084521b3)
Updating files: 100% (21112/21112), done.
HEAD is now at 7aa084521b3 Merge pull request #81694 from r-ryantm/auto-update/liblouis
$ nix-env -f /home/cole/.cache/nixpkgs-review/rev-f539a47dabe6fd614179ee7df12d596bdab1dff9-1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit f539a47dabe6fd614179ee7df12d596bdab1dff9
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/cole/.cache/nixpkgs-review/rev-f539a47dabe6fd614179ee7df12d596bdab1dff9-1/nixpkgs -qaP --xml --out-path --show-trace --meta
derivation 'gnome-tour-0.0.1' has invalid meta attribute 'override'
derivation 'gnome-tour-0.0.1' has invalid meta attribute 'overrideDerivation'
7 package updated:
nyx onioncircuits python2.7-stem (1.7.1 → 1.8.0) python3.7-stem (1.7.1 → 1.8.0) python3.8-stem (1.7.1 → 1.8.0) qutebrowser tor-exporter

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/cole/.cache/nixpkgs-review/rev-f539a47dabe6fd614179ee7df12d596bdab1dff9-1/build.nix
[9 built, 312 copied (1488.4 MiB), 328.1 MiB DL]
7 package built:
nyx onioncircuits prometheus-tor-exporter python27Packages.stem python37Packages.stem python38Packages.stem qutebrowser

$ nix-shell /home/cole/.cache/nixpkgs-review/rev-f539a47dabe6fd614179ee7df12d596bdab1dff9-1/shell.nix


```
