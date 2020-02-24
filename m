From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: add EECDH+AESGCM and EDH+AESGCM SSL ciphers
Date: Mon, 24 Feb 2020 15:26:05 +0000
Message-ID: <80952.c590379399@nixpkgs.nixlore.dev>
In-Reply-To: <80952@nixpkgs.nixlore.dev>
References: <80952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80952#issuecomment-590379399
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @fpletz @nh2 What was the justification for removing chacha20 ciphers in? [de8008a](https://github.com/NixOS/nixpkgs/commit/de8008a1b182ea2eb1740f8ca2aa2f7e3f37b5e1)
> 
> It seems like either a change was accidentally added to the git commit, or a sneak modification of the cipher list, because neither the commit message nor the PR mentioned this.
> 
> We should perhaps discuss what the cipher list should be, and then document the choices made (what ciphers are excluded, which ones are included) in the description for `sslCiphers`.
> 
> In my eyes, there's _no_ reason to _exclude_ ECDHE-ECDSA-CHACHA20-POLY1305 and ECDHE-RSA-CHACHA20-POLY1305 to the cipher list.

Chacha20-Poly1305 seems to be a part of the following term, it was not removed as you stated.

```
❯ openssl ciphers -v 'EECDH+aRSA+AESGCM'
TLS_AES_256_GCM_SHA384  TLSv1.3 Kx=any      Au=any  Enc=AESGCM(256) Mac=AEAD
TLS_CHACHA20_POLY1305_SHA256 TLSv1.3 Kx=any      Au=any  Enc=CHACHA20/POLY1305(256) Mac=AEAD
TLS_AES_128_GCM_SHA256  TLSv1.3 Kx=any      Au=any  Enc=AESGCM(128) Mac=AEAD
ECDHE-RSA-AES256-GCM-SHA384 TLSv1.2 Kx=ECDH     Au=RSA  Enc=AESGCM(256) Mac=AEAD
ECDHE-RSA-AES128-GCM-SHA256 TLSv1.2 Kx=ECDH     Au=RSA  Enc=AESGCM(128) Mac=AEAD
```
