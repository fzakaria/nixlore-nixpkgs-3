From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Refresh LinPhone ecosystem
Date: Sun, 24 Nov 2019 14:03:06 +0000
Message-ID: <74043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74043
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Main goal is to cleanup the last dependencies on `mbedtls_1_3` which has been EoL for a while now
\+ `mediastreamer-openh264` update
\+ fix many homepages pointing to non-existing pages under the linphone.org domain
\+ add `bcg729` library

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @7c6f434c

---

Result of `nix-review`

  12 package were build:
- bcg729
  - bctoolbox
  - belcard
  - belle-sip
  - belr
  - bzrtp
  - linphone
  - mediastreamer
  - mediastreamer-openh264
  - msilbc
  - ortp
  - trx

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74043
base-commit: a52d7674cc7bdf5fbccf1d273fadc58f008c839e
