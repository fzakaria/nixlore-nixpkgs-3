From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Rework iso boot: Use only grub2 and make it easer to add boot menu items
Date: Sat, 28 Mar 2020 11:19:36 +0000
Message-ID: <83585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83585
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Using two bootloaders isn't really a good idea, let's focus on just one

I found this https://willhaley.com/blog/custom-debian-live-environment/ which uses grub for all boot-related things and re-implemented the current boot-process using that

Additionally currently there seems to be a script to create a custom EFI boot image, etc

I've removed that all and it's now only creating a small boot image and loading the rest from the ISO, otherwise this causes havoc with some things such as my own ISO (which is 4gb) being detected as some odd 67mb thing and just launching an empty grub prompt on UEFI

Also that's an opportunity to re-style the grub image

---

~~Additionally I added "boot.persistence". It's a kernel parameter that allows replacing the ISO's tmpfs which gets mounted on / with a physical device, so one can boot from an ISO and use it like a normal OS (everything except the store is persistent)~~ Seperated into https://github.com/NixOS/nixpkgs/pull/83911

And I made it easier to add custom boot items

---

~~Currently booting shows a bunch of errors, I'll fix those~~ one error about echo, which is because we're using modloading to check if echo exists, otherwise it changes prefix to /boot and tries to load modules from there. but it's not a fatal error

~~Additionally history is a mess, I'll get to that later aswell~~ Rebased

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83585
base-commit: 88d2028549d0248e3415539fc0b38fc712b3c076
