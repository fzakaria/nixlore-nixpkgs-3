From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] curl3: fix build against recent openssl
Date: Fri, 25 Mar 2016 12:21:56 +0000
Message-ID: <14196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14196
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

The ancient curl3 does not support building against an
OpenSSL without SSLv2 support.  This "fixes" this problem
by 1) making TLSv1 the default; 2) causing selection of SSLv2 to
error out.

This patch was derived from
https://github.com/curl/curl/commit/c66b0b32fba175d5f096c944d8ec8f9f06299f4a

Although this PR is against staging, I actually tested the build on the release branch.

cc @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14196
base-commit: 803b21959e62bed3ebad6fc428311acf6f32ea8d
