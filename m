From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No SSL certificates in nix-shell --pure
Date: Fri, 16 Aug 2019 19:52:44 +0000
Message-ID: <66716.c522131441@nixpkgs.nixlore.dev>
In-Reply-To: <66716@nixpkgs.nixlore.dev>
References: <66716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66716#issuecomment-522131441
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason that SSL certificates are not bundled with OpenSSL is to allow system-wide certificates to be usable. For instance NixOS has the security.pki module that can be used to add custom certificates. Unfortunately, macOS does not come with an equivalent .crt bundle for us to use. As a result we rely on NIX_SSL_CERT_FILE, SSL_CERT_FILE, or /nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt to exist.

I think we can make this situation better by using the SecureTransport backend for curl by default (while still using the purer openssl and gnutls for fetchurl). This would use macOS's Security framework and still allow you to add custom certificates where needed.
