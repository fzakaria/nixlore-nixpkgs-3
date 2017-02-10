From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pcsclite: refactor
Date: Fri, 10 Feb 2017 00:02:14 +0000
Message-ID: <21991.c278816826@nixpkgs.nixlore.dev>
In-Reply-To: <21991@nixpkgs.nixlore.dev>
References: <21991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21991#issuecomment-278816826
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem as @fadenb, can no longer use my Yubikey.

I can get `--card-status` to do something with root:

```
% gpg2 --card-status
gpg: selecting openpgp failed: No such device
gpg: OpenPGP card not available: No such device
% sudo gpg2 --card-status
Reader ...........: 1050:0115:X:0
Application ID ...: D2760001240102000006038228730000
Version ..........: 2.0
Manufacturer .....: Yubico
Serial number ....: 03822873
Name of cardholder: Ruben Maher
Language prefs ...: en
Sex ..............: male
URL of public key : https://rkm.id.au/pubkey.txt
Login data .......: eqyiel
Signature PIN ....: forced
Key attributes ...: rsa2048 rsa2048 rsa2048
Max. PIN lengths .: 127 127 127
PIN retry counter : 3 3 3
Signature counter : 2
Signature key ....: 120A 486A 653C B77A 7F78  769E 32CF FFCA 503F CDAF
      created ....: 2016-02-07 07:03:10
Encryption key....: FFEC 9291 736D 8C49 6E42  5CD5 94E3 72F3 DC1F AA3D
      created ....: 2016-02-07 07:03:39
Authentication key: D6C0 6673 7534 B01E 3289  F549 3EA5 B597 1592 B446
      created ....: 2016-02-07 07:04:54
General key info..: [none]
```

And restarting `pcscd.service` has no effect:

```
% gpg2 --card-status
gpg: selecting openpgp failed: No such device
gpg: OpenPGP card not available: No such device
% sudo systemctl restart pcscd
% gpg2 --card-status
gpg: selecting openpgp failed: No such device
gpg: OpenPGP card not available: No such device
```
