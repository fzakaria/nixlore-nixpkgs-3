From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 3.13.0 -> 3.15.0
Date: Fri, 08 Jun 2018 08:00:09 +0000
Message-ID: <41656.c395681774@nixpkgs.nixlore.dev>
In-Reply-To: <41656@nixpkgs.nixlore.dev>
References: <41656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41656#issuecomment-395681774
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update! For testing I recompiled curl against wolfssl using the following shell.nix:
```nix
with import <nixpkgs> {};
let
  curlwolfssl = (curl.override {
    openssl = wolfssl;
  }).overrideDerivation (oldAttrs: {
    configureFlags =
      (builtins.filter (x: x != "--with-ca-fallback") oldAttrs.configureFlags)
      ++ ["--with-cyassl=${wolfssl}"];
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
I tested the resulting curl binary and compared its output against my local curl binary provided by Fedora:
```bash
curl -2 https://nixos.org
```
The first line gives an error message "curl: (35) CyaSSL does not support SSLv2" confirming that CyaSSL - which is the old name for wolfssl still referred to by curl - is indeed used.
