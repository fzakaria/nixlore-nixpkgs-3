From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildMaven: Support metadata-only dependencies
Date: Thu, 29 Nov 2018 17:53:58 +0000
Message-ID: <51240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51240
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Not all dependencies mentioned in a `pom.xml` necessarily *have* JARs or other build artifacts; some may be POMs (metadata) only. In this case, `metadata.url` may be set in a dependencies entry (inside the `project-info.json` file created by mvn2nix and consumed by buildMaven) where `url` is not present.

NixOS/mvn2nix-maven-plugin#17 contains an example, with notes on how to reproduce a failure (wherein `mvn2nix-maven-plugin` generates entries with no `url` for artifact-free POMs, and `buildMaven` subsequently fails).

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)) *None applicable*
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"` *"Nothing changed"*
- [ ] Tested execution of all binary files (usually in `./result/bin/`) *N/A*
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after) *N/A*
- [X] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51240
base-commit: cfb184f2cb81e32639564597a0bf820a6595900e
