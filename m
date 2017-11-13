From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neomutt: auxillary programs not found
Date: Mon, 13 Nov 2017 13:39:02 +0000
Message-ID: <31609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31609
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When using PGP in neomutt, the two auxillary programs `pgpewrap` and `pgpring` can be used, by defining something similar to this in configuration:

```
set pgp_encrypt_only_command="pgpewrap gpg --batch --quiet --no-verbose --output - --encrypt --textmode --armor --always-trust -- -r %r -- %f"
set pgp_encrypt_sign_command="pgpewrap gpg --passphrase-fd 0 --batch --quiet --no-verbose --textmode --output - --encrypt --sign %?a?-u %a? --armor --always-trust -- -r %r -- %f"
```
(also see [here](https://gist.github.com/flatcap/c0d567ea97ef1b68ecf3df698210f9a5))

Unfortunately, this currently fails, as those get currently installed to `${neomutt}/lib/neomutt/` (not in PATH), not to `${neomutt}/bin`.

When hard-coding the absolute path to the binary into configuration, things work, but this of course requires continous change of the configuration each time a new derivation is built. So I'd suggest to move those auxillary tools to `${neomutt}/bin`, or wrap the executable to add `${neomutt}/lib/neomutt` to PATH.

### Steps to reproduce
 - Start neomutt using above configuration.
 - Try to send PGP-encrypted email

/cc @cstrahan @erikryb @jfrankenau @vrthra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31609
