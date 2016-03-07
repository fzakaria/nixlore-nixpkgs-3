From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wolfssl: 3.7.0 -> 3.8.0
Date: Mon, 07 Mar 2016 10:07:29 +0000
Message-ID: <13731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13731
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Not built on nixos (I do not have it installed).
- [x] Built on platform(s): Linux (Fedora 22)
- [x] No packages in nixpkgs currently depend on wolfssl. However, curl successfully compiles against wolfssl with the nix shell script below.
- [x] Tested execution of curl built against wolfssl: `/nix/store/gc8hdffrc8k6p577rca69g8gxqy012y7-curl-7.47.1/bin/curl https://github.com/wolfSSL/wolfssl/`; works as expected.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Whilst at it, also changed fetchurl -> fetchFromGitHub.
###### Nix shell script used for testing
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13731
base-commit: 350b5193c0457d3e239c927fd61f8a935fb558fe
