From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox puts store paths into extensions.json and breaks when they are GCd
Date: Sat, 11 Jan 2020 13:16:25 +0000
Message-ID: <77514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77514
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I've just had Firefox updated from 72.0 to 72.0.1 (nixos-unstable), and I did a garbage collect, and Firefox failed to start with many errors (in the console) about /nix/store/ files not found (I don't have the errors available any more). I found store paths in ".mozilla/firefox/<profile>/extensions.json" that did not exist any more. I was able to get Firefox to run again by deleting that file.

**To Reproduce**
Steps to reproduce the behavior:
1. Update the system such that Firefox goes from 72.0 to 72.0.1.
2. nix-collect-garbage --delete-old
3. Try to start Firefox.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: firefox
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77514
