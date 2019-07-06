From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [r19.03] wireshark: 2.6.6 -> 2.6.9, security release
Date: Sat, 06 Jul 2019 23:27:34 +0000
Message-ID: <64404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64404
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Security release(s) fixing multiple issues:

 - https://www.wireshark.org/security/wnpa-sec-2019-06.html CVE-2019-9209
 - https://www.wireshark.org/security/wnpa-sec-2019-07.html CVE-2019-9208
 - https://www.wireshark.org/security/wnpa-sec-2019-08.html CVE-2019-9214
 - https://www.wireshark.org/security/wnpa-sec-2019-09.html CVE-2019-10895
 - https://www.wireshark.org/security/wnpa-sec-2019-10.html CVE-2019-10899
 - https://www.wireshark.org/security/wnpa-sec-2019-14.html CVE-2019-10894
 - https://www.wireshark.org/security/wnpa-sec-2019-15.html CVE-2019-10896
 - https://www.wireshark.org/security/wnpa-sec-2019-17.html CVE-2019-10901
 - https://www.wireshark.org/security/wnpa-sec-2019-18.html CVE-2019-10903
 - https://www.wireshark.org/security/wnpa-sec-2019-19.html (?)

~This probably slipped under the radar because they haven't assigned CVEs for these.~ Oh yes they have.

`nox-review` is happy on non-nixos linux x86_64, on macos 10.13 I only get build failures for packages that already won't build on my machine.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64404
base-commit: 799a080ba1b1f969e737279cb6e7758a30e28754
