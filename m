From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] New znc modules
Date: Sun, 26 May 2019 05:23:09 +0000
Message-ID: <62075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62075
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Switching a FreeBSD server I use for ZNC to NixOS and there aren't a lot of ZNC modules. I added a few I needed and more.

###### Things done
Added `ignore` and `clientaway` from [znc-contrib](https://github.com/kylef-archive/znc-contrib)
Added [`palaver`](https://github.com/cocodelabs/znc-palaver)

I was going to add more of the znc-contrib but I wasn't able to figure them out (yubikey uses extra C++ libraries and 2 are python; one of which is a rewrite of privmsg, which we already have, so w/e)

I've added them to the modules that load and ZNC still starts so I think that means they're working.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62075
base-commit: e380ef398761206954e51426d16a328eaba27fce
