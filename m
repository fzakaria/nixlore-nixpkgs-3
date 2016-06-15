From: "chrisfarms" <chrisfarms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go get x509: failed to load system roots and no roots provided
Date: Wed, 15 Jun 2016 20:04:44 +0000
Message-ID: <10875.c226303717@nixpkgs.nixlore.dev>
In-Reply-To: <10875@nixpkgs.nixlore.dev>
References: <10875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10875#issuecomment-226303717
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's an [open Go issue](https://github.com/golang/go/issues/14311) to support `SSL_CERT_FILE` which should resolve this.

In the meantime I think you need to ensure `/etc/ssl/certs/ca-bundle.crt` exists, since Go appears to happily guess that location.

this did the trick for me:

```
ln -s $SSL_CERT_FILE /etc/ssl/certs/ca-bundle.crt
```
