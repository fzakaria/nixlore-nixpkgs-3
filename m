From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex-mpv-shim: v1.7.12 -> v1.7.14
Date: Sat, 28 Mar 2020 07:28:21 +0000
Message-ID: <83561.c605408251@nixpkgs.nixlore.dev>
In-Reply-To: <83561@nixpkgs.nixlore.dev>
References: <83561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83561#issuecomment-605408251
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> nix-review pr 83561
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/83561/head:refs/nixpkgs-review/1
From https://github.com/NixOS/nixpkgs
 + e89a95b2d41...da155fe7511 refs/pull/83561/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/cole/.cache/nixpkgs-review/pr-83561-1/nixpkgs 774ddebd87174173db00a9e8160325be4fc5d3e8
Preparing worktree (detached HEAD 774ddebd871)
Updating files: 100% (21292/21292), done.
HEAD is now at 774ddebd871 Merge pull request #83472 from Mic92/propragate-darwin-go
$ nix-env -f /home/cole/.cache/nixpkgs-review/pr-83561-1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit da155fe7511c82dc2167e596f92ac65e018b3b12
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/cole/.cache/nixpkgs-review/pr-83561-1/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package updated:
plex-mpv-shim (1.7.12 → 1.7.14)

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/cole/.cache/nixpkgs-review/pr-83561-1/build.nix
[3 built, 18 copied (12.9 MiB), 3.6 MiB DL]
https://github.com/NixOS/nixpkgs/pull/83561
1 package built:
plex-mpv-shim

$ nix-shell /home/cole/.cache/nixpkgs-review/pr-83561-1/shell.nix
```
