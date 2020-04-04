From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zenith: 0.8.0 -> 0.8.1
Date: Sat, 04 Apr 2020 17:11:14 +0000
Message-ID: <84260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84260
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
0.8.1 has support for the htop's "p mode"  @Evils-Devils . It behaves almost exactly but for some reason I see things like "Web Content" instead of the "firefox" process. https://github.com/bvaisvil/zenith/issues/15

###### Things done
~~I removed `platforms.x86` temporary just to see if it builds for aarch64 this time and if not so I can report the exact error message upstream at https://github.com/bvaisvil/zenith/issues/19~~

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

/nix/store/cj484xb1pqp8k7fs2p68lilfn0zgyyb7-zenith-0.8.0	  34.8M
/nix/store/q2p6ylffsvpvqxf5p648nj7s3b4zw5f6-zenith-0.8.1	  34.8M

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84260
base-commit: 5572974c0d1bc496cef90e0dd7aaac81c5e5a1d9
