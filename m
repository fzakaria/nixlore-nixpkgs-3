From: "bfortz" <bfortz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [RFC] Adding a /opt symlink for easier installation of non-free, closed-source packages
Date: Sun, 07 Oct 2018 11:18:20 +0000
Message-ID: <47997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47997
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Many unfree, closed-source packages are installed in /opt on other linux distributions, and assume all the files lie there with some paths hard coded. Although wrappers and substitutions can help in fixing this, sometimes it is very difficult or impossible to make changes because the paths are hard-encoded in binary files. I got into such problems with the closed-source driver for my printer (Brother DCP-J152W). On my system, I fixed the problem by:
- adding /opt to pathToLinks in my configuration.nix
- manually making a symlink from /run/current-system/sw/opt to /opt

I was wondering if we should not have this as a default, or at least have a config option to do that automatically. This would reduce the cost of porting non-free apps to nixos imo, without breaking too much of reproducibility.

(Sorry if this has been discussed elsewhere, I could not find anything)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47997
