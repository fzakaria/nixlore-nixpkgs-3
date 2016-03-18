From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sqlite update broke pythonPackages.sqlalchemy[7-9]
Date: Fri, 18 Mar 2016 18:33:29 +0000
Message-ID: <14026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14026
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: `Linux 4.4.5 #1-NixOS SMP Wed Mar 9 23:35:58 UTC 2016 x86_64 GNU/Linux`
- System: `16.03.171.0b5026f`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `master`

d86633386f2f2b786628b3ca14609a710cc6b993 broke legacy `sqlalchemy` packages (only tested with the `pythonPackages`-set).

``` bash
$ git bisect start 1941c806106c64ffe3b37734d23b8e3835b86c8f 36506df7fe1e087fd0af99f8eb6ee71759fffa81
$ git bisect run nix-build -A python27Packages.sqlalchemy7
…
d86633386f2f2b786628b3ca14609a710cc6b993 is the first bad commit
```

Multiple options to solve this:
- revert the commit (an update will eventually have to be done)
- make sure no-one depends on sqlalchemy legacy versions (this would be the best choice, but can require a big amount of work)
- re-introduce an outdated `sqlite` version only used by `sqlalchemy` legacy version (I’ll prepare a PR shortly that follows this path)

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14026
