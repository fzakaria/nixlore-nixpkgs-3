From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] treewide: `set -u` everywhere
Date: Thu, 31 Oct 2019 02:33:42 +0000
Message-ID: <72347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72347
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2 years or so ago I made stdenv and cc-wrapper use `set -u`, which *enormously* helped with debugging. But I didn't want to change all of nixpkgs so I added lots of temporary `set +u`-ing. 

Well, I think it's now time to bring the benefit to all of nixpkgs. Why? Because we have another big repo-wide refactor going on https://github.com/NixOS/nixpkgs/pull/72074. This will make that much easier to debug, and hopefully get some momentum going for stdenv tech debt fixing. Everyone chip in!

In particular, I think this is the easiest stdenv refactor we'd like to make, Why? This has the nice property that programs that continue to not fail have the same behavior. [Actually, this is  not true with `trap` to catch failures or no `set -e`, but we use `set -e` and still fail after `trap`-ing.] That means it's very easy to debug; no getting a bunch of things working only to find some deeper dependency was built wrong and needing to backtrack, and no needing to debug complex failures.

I swear there was an issue for thus, but I couldn't find it.

Hydra job: https://hydra.nixos.org/jobset/nixpkgs/bash-no-undef-vars#tabs-evaluations

TODO:

- [x] Fix the broken things

- [x] Write release notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72347
base-commit: 3f88ba7b143b61159a1062b587787f5dc30758b8
