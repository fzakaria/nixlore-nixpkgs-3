From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: easier detection of mass rebuilds
Date: Wed, 28 Sep 2016 15:50:09 +0000
Message-ID: <19045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19045
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A wishlist coming from IRC discussion:
- [x] have a tool that outputs (numerically) how much a change would rebuild (e.g. a PR). `nox review-pr` [(link)](https://github.com/madjar/nox/blob/master/nox/review.py#L93) does something a bit different but it might be easy to modify it.
- [x] a GitHub bot that determines whether a PR is mass-rebuild.
  - [x] auto-tag the PR, and/or
  - [ ] give alert if a mass-rebuild PR is open against a non-staging branch.
- [ ] a rough time estimate could be done by summing average build time [reported by Hydra](http://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.libreoffice.x86_64-linux#tabs-charts).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19045
