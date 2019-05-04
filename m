From: "mebubo" <mebubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hplip: enable the plugin for aarch64
Date: Sat, 04 May 2019 17:01:20 +0000
Message-ID: <60927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60927
X-GitHub-Login: mebubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 is supported by the plugin since version 3.15.4 according to

  https://developers.hp.com/hp-linux-imaging-and-printing/release_notes

I have tested this change and it worked on my raspberry pi and with my
printer.

A minor caveat is that I had to revert to hplip 3.18.5 in order to be
able to build hplip itself for aarch64. The version 3.19.1 currently
fails to build on non-x86 because of

  https://bugs.launchpad.net/hplip/+bug/1785230

It is for this reason that I'm not adding aarch64-linux to the platforms
list for hplip in this commit.

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60927
base-commit: 1330269c1556e5600b1ea11061712cf649e72d4f
