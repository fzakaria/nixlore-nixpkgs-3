From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL peer certificate or SSH remote key was not OK (60)
Date: Fri, 11 Oct 2019 19:33:25 +0000
Message-ID: <70939.c541195841@nixpkgs.nixlore.dev>
In-Reply-To: <70939@nixpkgs.nixlore.dev>
References: <70939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70939#issuecomment-541195841
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `openssl` from nixpkgs now and it also works as expected:
```sh
$ echo $NIX_SSL_CERT_FILE
/etc/ssl/certs/ca-bundle.crt
$ SSL_CERT_DIR="" SSL_CERT_FILE="" /nix/store/k27q3yjvqn56axwycvyzivl49qhfj15v-openssl-1.1.1d-bin/bin/openssl s_client -CAfile $NIX_SSL_CERT_FILE -connect cache.nixos.org:443
CONNECTED(00000003)
depth=2 C = BE, O = GlobalSign nv-sa, OU = Root CA, CN = GlobalSign Root CA
verify return:1
depth=1 C = BE, O = GlobalSign nv-sa, CN = GlobalSign CloudSSL CA - SHA256 - G3
verify return:1
depth=0 C = US, ST = California, L = San Francisco, O = "Fastly, Inc.", CN = v2.shared.global.fastly.net
verify return:1
...
    Verify return code: 0 (ok)
    Extended master secret: yes
---
```
Using empty `$NIX_SSL_CERT_FILE` fails as expected:
```sh
$ NIX_SSL_CERT_FILE="" /nix/store/k27q3yjvqn56axwycvyzivl49qhfj15v-openssl-1.1.1d-bin/bin/openssl s_client -connect cache.nixos.org:443
...
    Verify return code: 20 (unable to get local issuer certificate)
```
