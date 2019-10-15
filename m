From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dpdk update and dpdk 17.11 lts init
Date: Tue, 15 Oct 2019 09:21:41 +0000
Message-ID: <66250.c542121395@nixpkgs.nixlore.dev>
In-Reply-To: <66250@nixpkgs.nixlore.dev>
References: <66250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66250#issuecomment-542121395
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error with nix-review:
```
~/src/nixpkgs nix-review pr 66250
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/66250/head:refs/nix-review/1
$ git worktree add /home/lass/.cache/nix-review/pr-66250-1/nixpkgs 8040e5c13b7dbf65c8fc9b55330ed96dc91175f1
Preparing worktree (detached HEAD 8040e5c13b7)
Updating files: 100% (20022/20022), done.
HEAD is now at 8040e5c13b7 Merge pull request #71168 from mmahut/jormungandr
$ nix-env -f /home/lass/.cache/nix-review/pr-66250-1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit d2aad0d1289a6dcc6db92365b736059ef6ed9ad3
Updating 8040e5c13b7..d2aad0d1289
Fast-forward
 pkgs/os-specific/linux/dpdk/default.nix     |  6 +++---
 pkgs/os-specific/linux/odp-dpdk/default.nix | 20 ++++++++++++++------
 pkgs/os-specific/linux/pktgen/default.nix   | 32 ++++++++------------------------
 3 files changed, 25 insertions(+), 33 deletions(-)
$ nix-env -f /home/lass/.cache/nix-review/pr-66250-1/nixpkgs -qaP --xml --out-path --show-trace --meta
error: while evaluating the attribute 'odp-dpdk' at /home/lass/.cache/nix-review/pr-66250-1/nixpkgs/pkgs/top-level/all-packages.nix:16424:3:
while evaluating 'callPackageWith' at /home/lass/.cache/nix-review/pr-66250-1/nixpkgs/lib/customisation.nix:108:35, called from /home/lass/.cache/nix-review/pr-66250-1/nixpkgs/pkgs/top-level/all-packages.nix:16424:14:
while evaluating 'makeOverridable' at /home/lass/.cache/nix-review/pr-66250-1/nixpkgs/lib/customisation.nix:67:24, called from /home/lass/.cache/nix-review/pr-66250-1/nixpkgs/lib/customisation.nix:112:8:
undefined variable 'pname' at /home/lass/.cache/nix-review/pr-66250-1/nixpkgs/pkgs/os-specific/linux/odp-dpdk/default.nix:18:63
```
