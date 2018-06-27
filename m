From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grafana: 5.1.4 -> 5.2.0, replace hard coded version
Date: Wed, 27 Jun 2018 13:44:30 +0000
Message-ID: <42653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42653
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[New release](https://github.com/grafana/grafana/releases/tag/v5.2.0) with bugfixes and new features.

###### Things done
Replaced the hard coded version with the packaged version
and updated the source URL which changed with the latest release.

Before this PR the displayed version for all minor and patch releases was hardcoded to 5.0.0:

before:
![before](https://user-images.githubusercontent.com/20464732/41977291-415bd924-7a1f-11e8-8c8d-f8cdb174e48a.png)

now:
![after](https://user-images.githubusercontent.com/20464732/41977299-44893b00-7a1f-11e8-9543-88b2999d345c.png)

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```
$ nix path-info -S /nix/store/qdq62vnk29h06sj1ljbi3ck635y62ssn-grafana-5.1.4-bin 
/nix/store/qdq62vnk29h06sj1ljbi3ck635y62ssn-grafana-5.1.4-bin	  601745400

$ nix path-info -S /nix/store/bymmr8wr96jkh71bl36cxhy08136aajd-grafana-5.2.0-bin
/nix/store/bymmr8wr96jkh71bl36cxhy08136aajd-grafana-5.2.0-bin	  607335720
```
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42653
base-commit: 9ce041a8c7b835ee23daf9bb74a864170da9637e
