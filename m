From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Peer certificate cannot be authenticated on openSUSE Tumbleweed
Date: Thu, 05 Apr 2018 15:16:22 +0000
Message-ID: <38284.c378972230@nixpkgs.nixlore.dev>
In-Reply-To: <38284@nixpkgs.nixlore.dev>
References: <38284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38284#issuecomment-378972230
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `NIX_SSL_CERT_FILE` to point to certificates:

```console
$ echo $NIX_SSL_CERT_FILE
/etc/ssl/certs/ca-certificates.crt
```

hope this helps.
Both openssl and go respect this variable.
