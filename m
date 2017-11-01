From: "dalaing" <dalaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos manual: Adds some examples of how to use fdisk.
Date: Wed, 01 Nov 2017 01:10:22 +0000
Message-ID: <31068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31068
X-GitHub-Login: dalaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a fairly basic usage, but it makes explicity the fact that
you should at least have a main partition and a swap partition,
and will save some users a bit of internet searching while they
are getting set up.

###### Motivation for this change

I know a few people who were curious about NixOS but stopped at the point of the manual that said "Use fdisk" with no further information.  I started writing this PR to address that, but as I started writing I remembered that there were quite a few points of confusion around the BIOS vs UEFI instructions when my team were all installing NixOS, so I decided to have a go at streamlining that as well - the plan being to at least partly address #9096.

Other than that, I don't want to modify much else in this PR - mostly to try to keep the scope of the change as small as possible.

It took a bit of effort to dig the requirements for partitions and formatting under the BIOS and UEFI schemes out of the various threads on the internet where people are mostly answering questions about what specs and standards require with examples of what works for them, which is often quite different or fragile.

I'm not particularly keen on trying to go through that process for everything else that is already in the guide, like whether the `refind` instructions are still valid for example.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31068
base-commit: 73fe83206e71dd5c19b11972cd07467547f10f3e
