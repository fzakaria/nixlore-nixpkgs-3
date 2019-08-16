From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 0.18.0 -> 0.18.1
Date: Fri, 16 Aug 2019 20:45:40 +0000
Message-ID: <66694.rc314883830@nixpkgs.nixlore.dev>
In-Reply-To: <66694.patch.6cb53ac9a676@nixpkgs.nixlore.dev>
References: <66694@nixpkgs.nixlore.dev> <66694.patch.6cb53ac9a676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66694#discussion_r314883830
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/bitcoin.nix b/pkgs/applications/altcoins/bitcoin.nix
> @@ -5,13 +5,13 @@
> [...]
> +  version = "0.18.1";
>  
>    src = fetchurl {
>      urls = [ "https://bitcoincore.org/bin/bitcoin-core-${version}/bitcoin-${version}.tar.gz"
>               "https://bitcoin.org/bin/bitcoin-core-${version}/bitcoin-${version}.tar.gz"
>             ];
> -    sha256 = "5e4e6890e07b620a93fdb24605dae2bb53e8435b2a93d37558e1db1913df405f";
> +    sha256 = "5c7d93f15579e37aa2d1dc79e8f5ac675f59045fceddf604ae0f1550eb03bf96";

Ack.  sha256 matches signature from the bitcoin core signing key:
```
-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA256

88f343af72803b851c7da13874cc5525026b0b55e63e1b5e1298390c4688adc6  bitcoin-0.18.1-aarch64-linux-gnu.tar.gz
cc7d483e4b20c5dabd4dcaf304965214cf4934bcc029ca99cbc9af00d3771a1f  bitcoin-0.18.1-arm-linux-gnueabihf.tar.gz
989e847b3e95fc9fedc0b109cae1b4fa43348f2f712e187a118461876af9bd16  bitcoin-0.18.1-i686-pc-linux-gnu.tar.gz
b7bbcee7a7540f711b171d6981f939ca8482005fde22689bc016596d80548bb1  bitcoin-0.18.1-osx64.tar.gz
063b757820fead6e94eac5a52859bcb6421e23db71e562ddd2ebacdeecc621b7  bitcoin-0.18.1-osx.dmg
425ee5ec631ae8da71ebc1c3f5c0269c627cf459379b9b030f047107a28e3ef8  bitcoin-0.18.1-riscv64-linux-gnu.tar.gz
5c7d93f15579e37aa2d1dc79e8f5ac675f59045fceddf604ae0f1550eb03bf96  bitcoin-0.18.1.tar.gz
3bac0674c0786689167be2b9f35d2d6e91d5477dee11de753fe3b6e22b93d47c  bitcoin-0.18.1-win64-setup.exe
b0f94ab43c068bac9c10a59cb3f1b595817256a00b84f0b724f8504b44e1314f  bitcoin-0.18.1-win64.zip
600d1db5e751fa85903e935a01a74f5cc57e1e7473c15fd3e17ed21e202cfe5a  bitcoin-0.18.1-x86_64-linux-gnu.tar.gz
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)

iQIcBAEBCAAGBQJdTRv7AAoJEJDIAZ42wulkf8wP/jADLdlJnXYIZACzR8fMF6Pc
HkDUU9wAspKwynYFIzz2hWT9zG7AANBOpHJFDuRRXklSOsRKGFXpQ9tfhkVrQCX8
nNWXzwRZYb9AZctbUctvj6XGm6+3kGGtCjrQUp3Cs4RDOSlRnhb2pA42g2dU9mcM
V9IkvGnGYka/0i2wYbO7EhgFHKxP0Kff9RmG+HW09sYGw+/3tpgoi0AfwK34vXBu
vxw3Urw3Ch3gf+pZ0GzV3O/kOleCeQDq/w52G1hy4yQC4eNFojY9hN9qBD46LMR/
wmly1LrWP9H/46+j7wXqHeEoplqPx4M6l6DLaKVWJQqnz4lQXDtZ1Tq5IjgAeT7Z
7oPNt7pJ11o/mVSGT5wTNF3+i+4FZOnRjQ22nlNtOkpdnNPL9jJYVCO9o17yfNu+
Qym+6MbN5LpYTzPkMgnY69Ezw+kZAeKmoeigtfrICkJYzOMYpXvj+vPDZZy6dEqf
TS0jsDYMel2YvFopBn+oIvLijnwqtf07oZ1ZERyhKAjot8Hy6242C6yedgIDhpWh
XTOfMifDmF88YRGMu3axpfVDDfZh+MeLpLYNL1TqRTp51MhK7xFBvnApcwCT69og
6Vxh+1q1lAlyXt+iI2UzXk7PO1fwWbFcYkjWW5n2Eqw1CnUAI1SRfLc/fWzHDSj5
pBqqYxrEUK7+OVqaBdFC
=iy6G
-----END PGP SIGNATURE-----
```
```
gpg: Signature made Fri Aug  9 03:08:43 2019 EDT
gpg:                using RSA key 90C8019E36C2E964
gpg: Good signature from "Wladimir J. van der Laan (Bitcoin Core binary release signing key) <laanwj@gmail.com>" [unknown]
Primary key fingerprint: 01EA 5486 DE18 A882 D4C2  6845 90C8 019E 36C2 E964
```
