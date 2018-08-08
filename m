From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [DO NOT MERGE] teamviewer service: fix PID file warning
Date: Wed, 08 Aug 2018 21:07:12 +0000
Message-ID: <44764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44764
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Teamviewer startup script doesn't support changing of PIDFile, it manages it's PIDFile in `/var/run/teamviewerd.pid`. This confuses systemd (services claims to be started but it haven't created `/run/teamviewerd.pid`). Systemd fixes this on it's own by creating second PID file in `/run/teamviewerd.pid`.

If someone wants to patch teamviewer startup scripts instead - we warned, it's a mess not worth bothering...

Fixes https://github.com/NixOS/nixpkgs/issues/44307

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44764
base-commit: c51043a1bde80d94cded6814995f2e05947f0909
