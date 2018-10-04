From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bitcoin: 0.16.3 -> 0.17.0
Date: Thu, 04 Oct 2018 23:46:26 +0000
Message-ID: <47855.c427204116@nixpkgs.nixlore.dev>
In-Reply-To: <47855@nixpkgs.nixlore.dev>
References: <47855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47855#issuecomment-427204116
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

I've verified that the hash

  0pkq28d2dj22qrxyyg9kh0whmhj7ghyabnhyqldbljv4a7l3kvwq

aka

  98ef39e851644bba1ac51edaa53c7c47c20a3980333def7bc642c8261a12785e

Corresponds to the hash in SHA256SUMS.asc signed by the bitcoin core binary
release key:

$ sha256sum --check --ignore-missing SHA256SUMS.asc
bitcoin-0.17.0.tar.gz: OK

$ gpg --verify SHA256SUMS.asc
gpg: Signature made 2018-10-03T01:53:25 PDT
gpg:                using RSA key 90C8019E36C2E964
gpg: Good signature from "Wladimir J. van der Laan (Bitcoin Core binary release signing key) <laanwj@gmail.com>" [unknown]
gpg: WARNING: This key is not certified with a trusted signature!
gpg:          There is no indication that the signature belongs to the owner.
Primary key fingerprint: 01EA 5486 DE18 A882 D4C2  6845 90C8 019E 36C2 E964
-----BEGIN PGP SIGNATURE-----

iIQEARYKACwWIQRbKx5PYiFrx0NirGHU+6L8RTWiqQUCW7alNg4camI1NUBqYjU1
LmNvbQAKCRDU+6L8RTWiqdaLAQDM70UqlLzFiTms/mfG4ee8mLUsYUflTgyyKt39
0cGWWQEAzi1IYjGp8OgoaZoeUyroy+UORtV2evxx7qxgNHIShAw=
=jyqq
-----END PGP SIGNATURE-----
```
I've signed this with my HSM key listed on my website: https://jb55.com/pgp.txt

ACK 8260af418d1089eb51594585d2d103cfe1140d3a
