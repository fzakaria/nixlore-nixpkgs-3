From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-prefetch-git should use git's --recursive for --fetch-submodules
Date: Fri, 08 Dec 2017 17:50:11 +0000
Message-ID: <32456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32456
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

nix-prefetch-git doesn't use the git --recursive flag for checking out submodules.  This causes the results to be slightly different than if it had used the git --recursive flag, which creates the submodule .git files as regular files rather than directories.

Some software expects its submodules to be cloned using --recursive rather than manually (https://github.com/pmodels/mpich/blob/4d7051752a9ea1bdce34654dc985d62665aea859/autogen.sh#L51). In general I think nix's git functions should behave as closely to what regular users are going to be doing as possible, to avoid weird problems when working with code that isn't Nix-aware.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32456
