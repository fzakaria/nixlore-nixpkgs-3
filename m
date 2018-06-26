From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to clone private repos at evaluation time?
Date: Tue, 26 Jun 2018 11:31:07 +0000
Message-ID: <42608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42608
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a write-up of a question I had, I will answer it myself below.

Some articles (like [this one](https://www.mpscholten.de/nixos/2016/07/07/private-github-repositories-and-nixos.html)) describe how to use private source code repositories in nix, e.g. with `fetchgitPrivate`.

The problem with this approach is that you have to give the `nixbld*` nix-daemon unix users access to an SSH key with which they can clone the private repo.

This doesn't work well if you just want to use your local user credentials (e.g. `ssh-agent`) to provide access to the repo.

Is there a way to clone at evaluation time, so that the SSH-agent works nicely?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42608
