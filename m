From: "dylex" <dylex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchgit: set GIT_CONFIG_NOSYSTEM
Date: Tue, 25 Jun 2019 14:41:12 +0000
Message-ID: <63774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63774
X-GitHub-Login: dylex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I ran into #63740 because fetchGit loads the system /etc/gitconfig, which didn't apply within the build environment. I'm proposing that nix-prefetch-git should set `GIT_CONFIG_NOSYSTEM` to ensure purity during fetching. Happy to supply a PR for this if this sounds reasonable.

### Steps to reproduce

Put something bad in `/etc/gitconfig` (in my case it was the `[filter "lfs"]` that git-lfs installs) and try to build something that triggers this (in my case paraview).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63774
