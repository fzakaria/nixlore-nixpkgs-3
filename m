From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cassandra: Add 3.0
Date: Wed, 15 Jun 2016 19:24:35 +0000
Message-ID: <16254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16254
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The latest Cassandra in NixOS is 2.1.
In order to communicate with 3.0 servers via the cqlsh shell, an updated package is required.
###### Things done
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I did not test _all_ binaries, but those that I required (`cqlsh`, `nodetool`).
I added 3.0 rather than replacing 2.1 due to the incompatibilities between Cassandra versions. I did not want to leave 2.1 users locked out of their database...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16254
base-commit: b4315e523f082d305003874703db45c5eda087a7
