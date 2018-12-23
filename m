From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] mono: drop minor versions and upgrade to 5.16.0.220
Date: Sun, 23 Dec 2018 00:24:47 +0000
Message-ID: <52712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52712
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Mono versions have proliferated in nixpkgs. I'm proposing to drop:
* 4.6 - Only used by fsharp 4.1 had known CVE
* 5.0 - Unused
* 5.4 - Only used by keepass but keypass seems to build fine against 5.16
* 5.8 - Only referred to by foundationdb but that also seems to build fine against 5.14
* 5.14 - Upgrade to 5.16

Cc @jraygauthier who pointed pythonnet to refer to Mono 4.6 (was there a reason?).

Cc mono peeps @kuznero @Mic92 @thoughtpolice @vrthra

Going forward, I propose that we only maintain the major versions (mono4 & mono5 at this time) to avoid loading hydra with useless builds and have packages randomly pointing to stale versions of mono when they probably don't need to.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52712
base-commit: 98625b2bee4cd36f01de370b5a7af0b8121f4e78
