From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldgallery: init at 2.0
Date: Thu, 31 Dec 2020 14:26:10 +0000
Message-ID: <86599.r560362260@nixpkgs.nixlore.dev>
In-Reply-To: <86599@nixpkgs.nixlore.dev>
References: <86599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86599#pullrequestreview-560362260
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Code looks good, but build is failing (`nixpkgs-review`):

```
error: anonymous function at /home/thiagoko/.cache/nixpkgs-review/pr-86599-1/nixpkgs/pkgs/development/node-packages/node-env.nix:3:1 called without required argument 'util-linux', at /home/thiagoko/.cache/nixpkgs-review/pr-86599-1/nixpkgs/pkgs/tools/graphics/ldgallery/viewer/node-composition.nix:8:13
(use '--show-trace' to show detailed location information)
nix eval --json (import /nix/store/rlqba15z5wcnh7msqq94jddxjswk2032-nixpkgs-review-2.4.2/lib/python3.8/site-packages/nixpkgs_review/nix/evalAttrs.nix /run/user/1000/tmp6b8iseyh) failed to run, /run/user/1000/tmp6b8iseyh was stored inspection
https://github.com/NixOS/nixpkgs/pull/86599 failed to build
$ git worktree prune
```
