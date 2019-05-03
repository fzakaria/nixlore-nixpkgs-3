From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] KDE / Plasma updates
Date: Fri, 03 May 2019 19:39:46 +0000
Message-ID: <60889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60889
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

KDE software in NixOS is not at the latest version. This patch `release-19.03` updates to
 - KDE frameworks 5.57
 - Plasma 5.15
 - KDE applications 19.04

I've been running my desktop on a nix channel with this patch for a few weeks. So far I've observed only one bug (https://bugs.kde.org/show_bug.cgi?id=406829). I have not been able to look into the details of the bug because:
 - I cannot get Qt 5.12.3 to compile to see if that fixes it (https://github.com/NixOS/nixpkgs/pull/60119)
 - I do not know how to install Qt package and up with debug symbols enabled.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [~] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60889
base-commit: 1ec4af135fedc428b23bacca6211dbb15b5f9e62
