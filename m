From: "ivan-m" <ivan-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Collision between cassandra and liquibase
Date: Tue, 15 Aug 2017 06:11:27 +0000
Message-ID: <28281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28281
X-GitHub-Login: ivan-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Both Cassandra and Liquibase install their `LICENSE.txt` file at the top level, but Cassandra seems to have some extra terms in its license, causing a conflict.

### Steps to reproduce

```
$ nix-env -iA nixpkgs.cassandra nixpkgs.liquibase
replacing old ‘cassandra-3.0.9’
replacing old ‘liquibase-3.5.3’
installing ‘cassandra-3.0.9’
installing ‘liquibase-3.5.3’
building path(s) ‘/nix/store/99dm82frmzrir201kp6cwip8pyg7wxfc-user-environment’
Wide character in die at /nix/store/64jc9gd2rkbgdb4yjx3nrgc91bpjj5ky-buildenv.pl line 79.
collision between ‘/nix/store/q1q6b0praj07xjsm2yzjwpm67pmb9v1z-liquibase-3.5.3/LICENSE.txt’ and ‘/nix/store/lgp50h69j7waixgzqg9c6f2i8k50ypdr-cassandra-3.0.9/LICENSE.txt’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages
builder for ‘/nix/store/qgs4ac3cdi18lbxgnlhj5z0i1mp7p20c-user-environment.drv’ failed with exit code 2
error: build of ‘/nix/store/qgs4ac3cdi18lbxgnlhj5z0i1mp7p20c-user-environment.drv’ failed
```

(I have tried setting priorities for both without any success.)

## Technical details

* System: macOS Sierra 10.12.6
* Nix version: 1.11.13
* Nixpkgs version: 17.09pre110532.50831d543d
* Sandboxing enabled: true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28281
