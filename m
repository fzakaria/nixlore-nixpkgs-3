From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wolfssl: 3.8.0 -> 3.9.0
Date: Wed, 23 Mar 2016 09:33:32 +0000
Message-ID: <14147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14147
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [ ] Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux (Fedora 22)
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

No packages depend on wolfssl; therefore additionally I tested the new library with the following nix script, which builds a version of curl that uses wolfssl rather than openssl:
``` nix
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
For the actual test, I ran
``` bash
/nix/store/q7xhmkmnq665hly3xyzajd96wrrzkkiq-curl-7.47.1/bin/curl https://github.com/wolfSSL/wolfssl/
```
and confirmed that this works as expected.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14147
base-commit: 7fe888e521fc523b77b1a4208b12c858d127e457
