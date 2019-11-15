From: "druimalban" <druimalban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git-annex: 5 out of 366 tests failed
Date: Fri, 15 Nov 2019 01:34:36 +0000
Message-ID: <73435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73435
X-GitHub-Login: druimalban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On Darwin, attempting to install the derivation results in it attempting to build it, and subsequent tests failing.

**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -iA nixpkgs.gitAndTools.git-annex

**Expected behavior**
I would expect it to fetch the package from cache, and otherwise the build and pass the tests, and install.

**Additional context**
This may well be specific to Darwin. I am unable to test otherwise.

I have attached the log of the build. It became rather long, so it's attached as a single file:
[log.txt](https://github.com/NixOS/nixpkgs/files/3849414/log.txt)

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

Unfortunately this didn't seem to work, presumably specific to Darwin. I'm using the channel nixpkgs-19.09-darwin, but it was also, up until a few weeks ago, a problem on nixpkgs-unstable.

I'm using macOS Catalina (10.15). It seemed to be a problem on Mojave too but I can't confirm that for sure. I hope this is useful. If there is additional information required I am very happy to provide it.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nixpkgs.gitAndTools.git-annex
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73435
