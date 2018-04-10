From: "jbboehr" <jbboehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/cockroachdb: create service
Date: Tue, 10 Apr 2018 01:48:03 +0000
Message-ID: <38665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38665
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Ease of configuring CockroachDB on NixOS

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Naming isn't quite consistent - the binary is called `cockroach` but the package is called `cockroachdb`. For consistency, I've used `cockroachdb` in all cases here.

I added one very basic test that checks if an insecure single-node cluster can boot and run `SHOW ALL CLUSTER SETTINGS`.

I wasn't quite sure who to put as the maintainer.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38665
base-commit: 1034aa8e9cb88dc21e5ab646f2e72a45a9294038
