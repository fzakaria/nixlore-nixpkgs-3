From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wireguard-go: remove from tree
Date: Fri, 08 Jun 2018 15:40:58 +0000
Message-ID: <41710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41710
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very disappointing to submit.

This .nix was accepted into nixpkgs in very poor state, and it took some
efforts to even clean it up to be acceptable. During the process, the
original submitter (and maintainer) was nowhere to be found and did not
participate.

Since then, the maintainer of the package has failed to update it, to
the point where the current version in the tree no longer works properly
with the tools. (We intentionally made some breaking changes while we
were shaking out bugs from the _first ever darwin release_.) But
probably the maintainer of the package isn't really aware of that.

In otherwords, this seems unmaintained. And for a project that's still
based on _snapshots_, it seems important to have active interested
maintainers who are using this stuff, following the project, and bumping
releases accordingly.

Therefore, I think the choices at hand are: find a new maintainer for
this, or just remove it. I hope you'll do the former; maybe it will come
down to the latter, which is what this commit does.

------------

As a point of clarification, based on an IRC inquiry: this PR here concerns the `wireguard-go` package. The `wireguard-tools` and `wireguard-modules` packages have *different* maintainers from this one, and those maintainers have been very on top of things for a long time now. So this PR has nothing to do with those two packages, but rather *only* `wireguard-go`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41710
base-commit: 8348134cc43bf6fffc8d565bb86d23bd5c55e761
