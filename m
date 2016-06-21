From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wolfssl: 3.9.0 -> 3.9.6, split package
Date: Tue, 21 Jun 2016 09:22:52 +0000
Message-ID: <16389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16389
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
1. Update wolfssl.
2. Split package similar to openssl so it can be used as a drop-in replacement for openssl.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Note that no package immediately depends on wolfssl, so for testing I've built curl with wolfssl as a replacement for openssl using the following nix shell script:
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
The resulting curl binary was tested with
```
curl https://nixos.org/
curl --sslv2 https://nixos.org/
```
which work as expected (the latter command gives `curl: (35) CyaSSL does not support SSLv2` confirming that it indeed uses wolfssl).

Note that I had to break a dependency cycle. I did this simply by removing the "wolfssl-config" binary. The dev package comes with a pkg-config .pc file anyway, so I hope this is an acceptable solution. If there is a more standard solution for this problem, I'd be happy to be pointed to it and to fix it accordingly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16389
base-commit: 0a8e613cea27d4a32ea43e73c2b5bf0ebcb54211
