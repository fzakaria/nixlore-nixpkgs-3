From: "svend" <svend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to use smart card with gpg2
Date: Wed, 19 Feb 2014 09:11:31 +0000
Message-ID: <1784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1784
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempting to access a gnupg smart card (http://g10code.com/p-card.html) fails:

```
$ gpg2 --card-status
gpg: selecting openpgp failed: Card error
gpg: OpenPGP card not available: Card error
```

I believe this is because the gnupg package does not depend on the pcsclite package, which provides libpcsclite.so.1. The scdaemon man page states:

```
       --pcsc-driver library
              Use  library to access the smartcard reader.  The current default is ‘libpcsclite.so’.  Instead of using this option you
              might also want to install a symbolic link to the default file name (e.g. from ‘libpcsclite.so.1’).
```

On a debian system where the card works, running gpg2 spawns a scdaemon process which starts the following process: `gnupg-pcsc-wrapper -- 1 libpcsclite.so.1`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1784
