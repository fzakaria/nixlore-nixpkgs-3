From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: respect NIX_SSL_CERT_FILE, remove 3.5.10 on darwin
Date: Wed, 10 Apr 2019 07:09:49 +0000
Message-ID: <58611.c481563372@nixpkgs.nixlore.dev>
In-Reply-To: <58611@nixpkgs.nixlore.dev>
References: <58611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58611#issuecomment-481563372
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, our gnutls currently does not have a patch to honor `NIX_SSL_CERT_FILE` :-)  The only thing it has is:
```nix
lib.optional stdenv.isLinux "--with-default-trust-store-file=/etc/ssl/certs/ca-certificates.crt"
```
