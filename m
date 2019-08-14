From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 4.0.0 -> 4.1.0
Date: Wed, 14 Aug 2019 07:15:43 +0000
Message-ID: <66191.c521130823@nixpkgs.nixlore.dev>
In-Reply-To: <66191@nixpkgs.nixlore.dev>
References: <66191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66191#issuecomment-521130823
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for merging, and sorry for the delay in my response. I've tested the update just now and all looks good. For the record, no package currently depends on wolfssl, so for testing I recompiled curl against wolfssl using the following shell.nix:
```nix
with import <nixpkgs> {};
let
  curlwolfssl = (curl.override {
    openssl = wolfssl;
  }).overrideDerivation (oldAttrs: {
    configureFlags =
      # --with-ca-fallback does not work with wolfssl
      (builtins.filter (x: x != "--with-ca-fallback") oldAttrs.configureFlags)
      ++ ["--with-wolfssl=${wolfssl}" "--without-ssl"];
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
curl --cacert /etc/ssl/certs/ca-bundle.crt https://nixos.org > 1.txt
/usr/bin/curl https://nixos.org > 2.txt
diff 1.txt 2.txt
```
The first line gives an error message "curl: (35) wolfSSL does not support SSLv2" confirming that wolfssl is indeed used. Diff of output of local curl and this new curl shows identical outputs as expected.
