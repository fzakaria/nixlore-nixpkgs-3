From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] Cross compilation changes, with enphasis on (haskell) GHC HEAD
Date: Tue, 18 Apr 2017 01:49:29 +0000
Message-ID: <24983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24983
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is initially a dump of a bunch of fixes and improvement I did for cross compilation for work---quite accelerating the pace I originally had in mind to do on my own :). I did slap-dash merge to put something up here (which seems to already have a conflict...) mainly to get a view-able diff up for those asking me about this. Within the next 2 weeks I'll try to make more progress cleaning things up so this is in a reviewable and mergeable state---the prior work which makes this cleanable is now done as of today so time to get the ball rolling.

This doesn't quite subsume https://github.com/NixOS/nixpkgs/pull/21268 as that as some further hash-preserving cleanups (e.g. the "build wrappers" file), which aren't part of this. Once this is in, that should be easy to rebase.

I doubt there is a good way to farm out cleaning up git history, but if anyone want to give it a shot, I'd really, really appreciate.

CC @dmjio @bgamari @elitak @copumpkin

###### Things done

- [ ] Leverage https://github.com/NixOS/nixpkgs/pull/24610 (e.g. no more `targetPlatform.config or ""` needed).
- [ ] Squash history into something reviewable.
- [ ] Remove unneeded GHC patches because stuff has been upstreamed in that project.
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24983
base-commit: a24031317ae74400473013b91543b03a24ec3872
