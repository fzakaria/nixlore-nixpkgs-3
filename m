From: "dkellner" <dkellner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mutt lacking useful default configuration for S/MIME and GnuPG
Date: Wed, 01 Nov 2017 18:38:12 +0000
Message-ID: <31102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31102
X-GitHub-Login: dkellner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you want to use S/MIME or GnuPG with Mutt on e.g. Debian, the "wiring" of the needed tools is done for you system-wide. They will source a stripped-down version of Mutt's [contrib/smime.rc](https://dev.mutt.org/hg/mutt/file/mutt-1-9-1-rel/contrib/smime.rc) and [contrib/gpg.rc](https://dev.mutt.org/hg/mutt/file/mutt-1-9-1-rel/contrib/gpg.rc) including settings like:

```
set smime_encrypt_command="openssl smime -encrypt -%a -outform DER -in %f %c"
set smime_decrypt_command="openssl smime -decrypt  -passin stdin -inform DER -in %f -inkey %k -recip %c"
...
set pgp_decode_command="gpg --status-fd=2 %?p?--passphrase-fd 0? --no-verbose --quiet --batch --output - %f"
set pgp_decrypt_command="gpg --status-fd=2 %?p?--passphrase-fd 0? --no-verbose --quiet --batch --output - %f"
...
```

This is not the case for the Mutt package in NixOS. In order to get S/MIME and GnuPG to work, you need to include those settings yourself. I would say we could give useful defaults for those settings that most users won't even have to think about.

I'm quite new to NixOS, so I'm not sure how to proceed here. Is it desirable to just source the same default configuration as Debian does (i.e. a stripped-down version of Mutt's sample configurations), or should we introduce new options `smimeSupport`/`gpgSupport`?

cc mutt maintainers @the-kenny @rnhmjoj

-----

And in case somebody is searching the internet for the error messages you will get in the meantime, I add them here. For now the problem can be solved by copying `contrib/smime.rc` and/or `contrib/gpg.rc` to `~/.mutt/` and sourcing them in `muttrc`.

### S/MIME
`.muttdebug0` (with `mutt -d5`) contains:
```
[2017-11-01 19:24:35] Failed on attachment of type application/pkcs7-mime.
[2017-11-01 19:24:35] Bailing on attachment of type application/pkcs7-mime.
[2017-11-01 19:24:35] Could not copy message
```

### GnuPG
`.muttdebug0` (with `mutt -d5`) contains:
```
[2017-11-01 19:27:25] Could not decrypt PGP message
[2017-11-01 19:27:27] Failed on attachment of type multipart/encrypted.
[2017-11-01 19:27:27] Bailing on attachment of type multipart/encrypted.
[2017-11-01 19:27:27] Could not copy message
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31102
