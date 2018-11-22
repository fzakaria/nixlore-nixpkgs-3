From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sysdig: 0.23.1 -> 0.24.1
Date: Thu, 22 Nov 2018 21:44:30 +0000
Message-ID: <50929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50929
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

* support kernels 4.14.0 to 4.19.x

Minimum supported version [defined in quirks.h](https://github.com/draios/sysdig/blob/0.24.1/driver/bpf/quirks.h#L15)
Compatibility with 4.19 introduced in https://github.com/draios/sysdig/commit/4f433df34dbea0e4bd7dbd94a806aaedd36c2db5 and https://github.com/draios/sysdig/commit/d32e5c5fc92b8ef4ea9e3306024649159c29129e

* move cmake and perl into native build inputs

* licensing change:
  - userspace programs are now licensed under Apache 2.0
  - kernel module is now licensed under both MIT and GPLv2

See https://github.com/draios/sysdig/commit/e404c50c346ce1a2750446aeaac59f4062f33b0a

---
/cc @7c6f434c @Mic92

I haven't tested booting with the module loaded, but it builds fine for 4.14

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50929
base-commit: bcf736b325cbc577ed083995366396656e93e96c
