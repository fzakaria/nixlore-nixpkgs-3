From: "martijnvermaat" <martijnvermaat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cloud-utils: fix dependency on gnused in $PATH
Date: Thu, 26 May 2016 23:35:08 +0000
Message-ID: <15737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15737
X-GitHub-Login: martijnvermaat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes #15736
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

The cloud-utils package was extracted from inline use in
`amazon-grow-partition` where it used `gnused` in the initrd, probably
for legacy reasons. Now that it can be used separately, it should use
just `sed` which is provided by the stdenv.

Also, `amazon-grow-partition` can now do away with the `gnused` alias.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15737
base-commit: e746e1ffbc8ff2283cb696ec6f0c23ce726ede87
