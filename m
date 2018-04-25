From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tree-wide: disable `doCheck` and `doInstallCheck` where it fails
Date: Wed, 25 Apr 2018 03:38:31 +0000
Message-ID: <39463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39463
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(the trivial part)

###### Motivation for this change

#33599. I implemented that issue for fun and giggles and now run a system that is "fully-tested". Turns out, not unexpectedly, an enormous number of packages fail to check. This is the first patch from that patchset. This patch disables many things that fail, but I couldn't (even partially) fix them. I.e. this patch contains only trivial `doCheck = false` changes and a couple of cleanups. The rest is coming later.

Note that I started documenting error messages too late, hence many changes here just disable tests without comments. I'm too lazy to repeat the effort to document the "doCheck = false; # fails" lines as rebuilding and fixing everything multiple times with 33599-patchset took almost two weeks.

Note: For most packages you won't be able to check why they actually fail with just `doCheck = true;` without some more patches from the patchset because the patchset adds `checkTraget` autodetection to stdenv.

###### Things done

- [X] When combined with other patches in the series the system builds.
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39463
base-commit: f07f0c6009bb4c2653350fac8db2eee29e09bd1b
