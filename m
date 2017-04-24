From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Host vs. target unconfuse
Date: Mon, 24 Apr 2017 21:43:49 +0000
Message-ID: <25194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25194
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`stdenv.cross` is a silly attribute that needs to go leaving the well-defined `hostPlatform` and `targetPlatform`. This PR doesn't remove it, but changes its definition: before it tracked the target platform which is sometimes more useful for compilers, and now it tracks the host platform which is more useful for everything else. Most usages are libraries, falling in the "everything else" category, so changing the definition makes sense to appease the majority. The few compiler (gcc in particular) uses that exist I remove to use `targetPlatform` --- preserving correctness and becoming more explicit in the process.

I would also update the documentation aside mentioning `stdenv.cross` as deprecated, but the definition given actually erroneously assumes this PR is already merged!

This is split off from https://github.com/NixOS/nixpkgs/pull/25047

###### Things done

I commandeered and old jobset of mine to create http://hydra.nixos.org/jobset/nixpkgs/pr-25194 to test, because I couldn't figure out how to run a hydra job locally. http://hydra.nixos.org/eval/1353037?compare=cross-trunk shows no regressions. Yay!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25194
base-commit: 331efb3d74bcfca3de3fd7679c02cd1ed592de8d
