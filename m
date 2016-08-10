From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wolfssl: 3.9.6 -> 3.9.8
Date: Wed, 10 Aug 2016 10:25:31 +0000
Message-ID: <17628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17628
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Keeping track of latest upstream version.
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file).
    on non-NixOS) Note: I used `nix-shell --option build-use-chroot true`
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux (Fedora 24)
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"` (see note below)
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Note that no package immediately depends on wolfssl, so for testing I've built curl with wolfssl as a replacement for openssl using the following nix shell script:
``` .nix
with import <nixpkgs> {};
let
  curlwolfssl = (curl.override {
    openssl = wolfssl;
  }).overrideDerivation (oldAttrs: {
    configureFlags = oldAttrs.configureFlags ++ [
      "--with-cyassl=${wolfssl}"
    ];
  });
in
{
  my-env = stdenv.mkDerivation {
    name = "my-env";
    buildInputs = [
      curlwolfssl
    ];
  };
}
```
The resulting curl binary was tested with
```
curl https://nixos.org/
curl --sslv2 https://nixos.org/
```
which work as expected (the latter command gives curl: `(35) CyaSSL does not support SSLv2` confirming that it indeed uses wolfssl).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17628
base-commit: ebffa9fd06af825d161d9da8d43f93ddb6b1f313
