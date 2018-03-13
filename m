From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aws-auth: remove
Date: Tue, 13 Mar 2018 22:09:37 +0000
Message-ID: <36938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36938
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer works with current awscli versions, unmaintained upstream.

###### Motivation for this change
Turns out `aws-auth` used a bit of a hack to work - it was reliant on a specific file name format for `awscli`'s credential cache, which of course has no reason to stick to a particular format, so is broken from `1.14` onwards. See https://github.com/alphagov/aws-auth/issues/1 - as you can see there *does* exist a patch to make this work with `1.14`, but of course *it* also relies on a specific format and is just as likely to break again. I think the best thing long term is probably to retire this package and I might point the `release-18.03` version at the patched version for continuity? Currently it's broken, along with `release-17.09`'s version too, thanks to its `awscli` version being quietly bumped up to the `1.14` branch without warning a few weeks ago...

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36938
base-commit: ba816ee08721d0c2f5f7e6652091bed085ac7687
