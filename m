From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] docker.nix: Add options for named volumes and networks
Date: Wed, 10 Jul 2019 15:39:49 +0000
Message-ID: <64580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64580
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I was porting some `docker-compose` stuff to `docker-containers.nix` and found the lack of declarative networks and volumes.

###### Things done
* Added options:
  * `services.docker.volumes = [ "one" "two" ];`
  * `services.docker.networks.foo = {};`
* Added tests

A few notes:

* Code runs in a `docker.service` `postStart`, since I didn't want to tie it to any particular way to run docker containers, plus these entities are "docker-global", and so I think they fit well in the `docker` module.
* This is probably incompatible with imperative creation of volumes and networks. The code removes any named volumes and networks other than the default ones and the ones declared in the module.
* The "remove unnecessary things" code is a little more complex than I had hoped for. At least, turns out you can just use `grep` to do a set complement, which is nice.
* I have never written any nixos tests before, I'm not sure if the way I test for entity removal is the way to go here; feedback is most welcome.
* `nix-build -A nixosTests.docker` passes on my computer.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64580
base-commit: ed056fc87eb443e38bd42707f8e3c8ee6106ac76
