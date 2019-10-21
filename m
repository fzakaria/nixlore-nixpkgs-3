From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Mon, 21 Oct 2019 12:21:03 +0000
Message-ID: <70352.c544489132@nixpkgs.nixlore.dev>
In-Reply-To: <70352@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#issuecomment-544489132
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could use fetchurl and a known-hash to fetch images upfront, but it doesn't look like the image on that path is stable, but regularily updated, right?

Not so regularly, but there is no way to pinpoint. But the image is only about 25 MByte in size. Maybe having all of it on web archive will work?

> We can't start this bunch of random numbers, but we can at least check the import and verification phase worked.

That sounds really clever. I don't know how to do it though :laughing:

This is the tail of output by current state of the PR:
```
SHA256 checksum of https://nspawn.org/storage/ubuntu/bionic/tar/image.tar.xz is valid.
gpg: Signature made Thu Aug  1 16:39:51 2019 UTC
gpg:                using RSA key 575DE88794A45D84456D8897A232A512E7D0BA83
gpg: Good signature from "Christian Rebischke (nspawn.org masterkey) <nspawn@nspawn.org>" [unknown]
gpg: WARNING: Using untrusted key!
Signature verification succeeded.
Created new local image 'ubuntu'.
Operation completed successfully.
Exiting.
==== AUTHENTICATING FOR org.freedesktop.systemd1.manage-units ====
Authentication is required to start 'systemd-nspawn@ubuntu.service'.
Multiple identities can be used for authentication:
 1.  System administrator (root)
 2.  user
Choose identity to authenticate as (1-2): 2
Password:
==== AUTHENTICATION COMPLETE ====
==== AUTHENTICATING FOR org.freedesktop.machine1.shell ====
Authentication is required to acquire a shell in a local container.
Multiple identities can be used for authentication:
 1.  System administrator (root)
 2.  user
Choose identity to authenticate as (1-2): 2
Password:
==== AUTHENTICATION COMPLETE ====
Connected to machine ubuntu. Press ^] three times within 1s to exit session.
root@bionic:~#
```
