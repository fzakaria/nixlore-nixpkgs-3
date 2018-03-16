From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] splix: move to DRVs over PPDs
Date: Fri, 16 Mar 2018 01:01:17 +0000
Message-ID: <37151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37151
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Install .drvs instead of .ppds for CUPS to generate PPDs by itself. Hopefully fixes #36876.

Also enable JBIG support for newer printers.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

@husnoo Can you test if this fixes the issue for you? Probably you'll need to:

1. Remove your printer;
2. Verify that adding it again doesn't work (prints garbage) to ensure your fixed PPD is gone;
3. Remove printer;
4. Apply this patch to nixpkgs and `nixos-rebuild switch`;
5. Add the printer and see if it works.

@peti I was able to add a bogus Samsung ML-2160 printer into CUPS (using a fake IPP URL). Generated PPD looks okay. Can you try to reproduce this? Maybe you have something unusual in your CUPS configuration?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37151
base-commit: 9c8137ca81fec5db81e0b9dc28055fa02548eeae
