From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/release-combined: adds aarch64-linux as supported
Date: Wed, 19 Dec 2018 18:35:18 +0000
Message-ID: <52534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52534
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This was previously removed in 74c4e30 .

This will allow hydra to build iso and sd images for aarch64-linux, and share a common channel with the x86-based platforms.

Additionally build `iso_minimal_new_kernel` on aarch64-linus too.

With #51397 merged, the UEFI iso images build for aarch64-linux too.

 * [short `#nixos-dev` discussion](https://logs.nix.samueldr.com/nixos-dev/2018-12-19#1545242351-1545243048;)

###### Things done

- ✔️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ✔️ NixOS
   - ⬜ macOS
   - ⬜ other Linux distributions
- ✔️ Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- ⬜ Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- ⬜ Tested execution of all binary files (usually in `./result/bin/`)
- ⬜ Determined the impact on package closure size (by running `nix path-info -S` before and after)
- ✔️ Assured whether relevant documentation is up to date
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

* * *

Tested this way:
```
~/tmp/nixpkgs/nixpkgs $ time nix-instantiate nixos/release-combined.nix --show-trace
warning: dumping very large path (> 256 MiB); this may run out of memory
trace: Default desktop manager (gnome-xorg) not found at evaluation time.
These are the known valid session names:
  services.xserver.desktopManager.default = "xterm";
  services.xserver.desktopManager.default = "none";
It's also possible the default can be found in one of these packages:
  gnome-session-3.30.1

warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/nyii59byg1fs2isl3vbhxdhf88vz96g9-nixos-19.03pre56789.gfedcba.drv

 → exit status: 0
 → user: 439.03, system: 17.78, elapsed: 6:19.25
 → cpu: 120%, max mem: 12231108, avg mem: 0, unshared: 0
 → I/O: <I:0 O:0>, sock: <r:0 s:0>
```
The trace seen here is also present on the branch this is based-off from. The time it took, though, was *4:33.09*.

---

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52534
base-commit: 25eb8419d9d36dcb53f8ff1f3199bd35289ad482
