From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Fri, 01 Jan 2021 17:06:13 +0000
Message-ID: <85827.c753344844@nixpkgs.nixlore.dev>
In-Reply-To: <85827@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#issuecomment-753344844
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @abathur we probably need `recurseIntoAttrs` on the resholve set for it to be detected by `nix-env -qa` and thus borg and nixpkgs-review, as well as hydra. Or put both resholve and resholvePackage at the top level.

@lheckemann Thanks--this seems to work. After committing https://github.com/NixOS/nixpkgs/pull/85827/commits/4098b2f08a39b510726fd3091370a527ddd1b25d I got the following out of nixpkgs-review:

```console
$ nix run nixpkgs#nixpkgs-review rev HEAD
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /Users/abathur/.cache/nixpkgs-review/rev-4098b2f08a39b510726fd3091370a527ddd1b25d/nixpkgs 0587d518db1b4c88eab4c09c902317a4dd9b2a7f
Preparing worktree (detached HEAD 0587d518db1)
Updating files: 100% (23689/23689), done.
HEAD is now at 0587d518db1 Merge pull request #107891 from lukegb/smokeping-prober
$ nix-env -f /Users/abathur/.cache/nixpkgs-review/rev-4098b2f08a39b510726fd3091370a527ddd1b25d/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 4098b2f08a39b510726fd3091370a527ddd1b25d
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix-env -f /Users/abathur/.cache/nixpkgs-review/rev-4098b2f08a39b510726fd3091370a527ddd1b25d/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package added:
resholve.resholve (init at 0.3.0)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /Users/abathur/.cache/nixpkgs-review/rev-4098b2f08a39b510726fd3091370a527ddd1b25d/build.nix
1 package built:
resholve.resholve

$ nix-shell /Users/abathur/.cache/nixpkgs-review/rev-4098b2f08a39b510726fd3091370a527ddd1b25d/shell.nix
```
