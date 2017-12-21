From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] [WIP/RFC] update firefox on 17.09
Date: Thu, 21 Dec 2017 21:53:54 +0000
Message-ID: <32956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32956
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

Update firefox to the most recent stable release, fixes https://github.com/NixOS/nixpkgs/issues/32655.

https://www.mozilla.org/en-US/firefox/57.0/releasenotes/
https://www.mozilla.org/en-US/firefox/57.0.1/releasenotes/
https://www.mozilla.org/en-US/firefox/57.0.2/releasenotes/

Notably:

> Firefox now exclusively supports extensions built using the WebExtension API, and unsupported legacy extensions will no longer work. Learn more about our efforts to improve the performance and security of extensions

has potential to break many commonly used extensions. OTOH the latest release incorporates a number of security fixes that may be difficult to backport individually on top of current firefox included in 17.09.

Note this uses a binary distribution of rust / cargo as I can't figure out how to bootstrap a recent enough version of cargo without either:

- breaking backward compatibility of `buildRustPackage`
- breaking something else in the process
- breaking i686-linux support

(or a combination of any of the above). My rust packing knowledge is severely lacking though.

This uses rust 1.19.0 but we could perhaps jump straight to 1.22.1 (latest upstream stable release) which should cover minimum required rust version for firefox build for the whole of 17.09 supported lifetime - https://wiki.mozilla.org/Rust_Update_Policy_for_Firefox#Schedule.

I'm also unsure if it makes sense to expose the new rust version attribute as top-level as it's only meant to be consumed by firefox.

I have not yet tested build of all dependent packages as the nss / nspr update required by firefox triggers quite a rebuild and I wanted to check first the overall direction of this PR was acceptable.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32956
base-commit: d85d144fd719e58cc344237bc1058284cf915904
