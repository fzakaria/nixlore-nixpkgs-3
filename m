From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox fails to build on release-17.09
Date: Wed, 15 Nov 2017 16:31:59 +0000
Message-ID: <31706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31706
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building firefox fails on the latest `release-17.09` (b0e50cc7b97f96c7624bcabebf9ae5de51566225):
```
$ nix-build -A firefox
...
ERROR: Rust compiler 1.17.0 is too old.

To compile Rust language sources please install at least
version 1.19.0 of the 'rustc' toolchain and make sure it is
first in your path.
```
We probably need to cherry-pick the following on `release-17.09`:

commit 7bd191df6a861e02d5bf2b36a03f6dc70e3e6bfd
Author: zimbatm <zimbatm@zimbatm.com>
Date:   Wed Oct 4 17:41:16 2017 +0100

    rust: 1.17.0 -> 1.20.0

commit d170c2ceadde34a1ee4844fe59d876351331b707
Author: zimbatm <zimbatm@zimbatm.com>
Date:   Sun Oct 8 19:26:40 2017 +0100

    cargo: use fetchFromGitHub

commit 5f8cf0048ea089fa73d17512fc4f9f0f0644e225
Author: Kevin Cox <kevincox@kevincox.ca>
Date:   Sat Aug 5 15:38:48 2017 +0100

    rust: update cargo builder to fetch registry dynamically

commit 6bbce42fe7909fc0096f27be2f7958cf53f6ac17
Author: zimbatm <zimbatm@zimbatm.com>
Date:   Thu Oct 19 22:29:28 2017 +0000

    cargo: 0.21.1 -> 0.22.0

Unfortunately they can't be cherry-picked cleanly.

@zimbatm @taku0 ping.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31706
