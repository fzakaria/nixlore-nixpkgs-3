From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enhancement: nix-prefetch-git with multiple refs
Date: Fri, 03 Nov 2017 16:53:36 +0000
Message-ID: <31200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31200
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running nix-prefetch-git against a repo in a loop to get the hashes for multiple refs in that repo is very slow.  It's possible to hack together a solution manually using git checkout and nix-hash in a loop, but this will break if the hashing method for fetchgit changes in the future.  If nix-prefetch-git accepted multiple git refs as its input, this process could be significantly sped-up.

I might write up this patch myself, just filing an issue to keep track of it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31200
