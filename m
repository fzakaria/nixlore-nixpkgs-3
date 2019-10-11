From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL peer certificate or SSH remote key was not OK (60)
Date: Fri, 11 Oct 2019 10:51:02 +0000
Message-ID: <70939.c541015879@nixpkgs.nixlore.dev>
In-Reply-To: <70939@nixpkgs.nixlore.dev>
References: <70939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70939#issuecomment-541015879
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for that link. The initial problem in that thread was solved with this:
> My initial guess is that NIX_SSL_CERT_FILE isn’t set properly in your shell. Did you make sure to create a new shell that sources the Nix profile setup, instead of just manipulating your PATH to include nix?

Which didn't solve things for me.

I started a new login shell after installing nix and my environment seems ok:
```sh
$ echo $NIX_SSL_CERT_FILE
/etc/ssl/certs/ca-bundle.crt
$ SSL_CERT_DIR="" SSL_CERT_FILE="" /usr/bin/openssl s_client -CAfile $NIX_SSL_CERT_FILE -connect cache.nixos.org:443
...
SSL-Session:
    Protocol  : TLSv1.2
    Cipher    : ECDHE-RSA-AES128-GCM-SHA256
    Session-ID: 42DC7AFC5AED14C286E7E3098E43758DB5C9D422D7EAF7A84258C174FADE5E03
    Session-ID-ctx:
    ...
    Start Time: 1570787548
    Timeout   : 300 (sec)
    Verify return code: 0 (ok)
---
```
Without `-CAfile` the verification fails as expected.
