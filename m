From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpgme: disable tests on darwin
Date: Fri, 07 Jun 2019 20:35:05 +0000
Message-ID: <62836.c500029785@nixpkgs.nixlore.dev>
In-Reply-To: <62836@nixpkgs.nixlore.dev>
References: <62836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62836#issuecomment-500029785
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked on alternative solution along the lines of:
```bash
substituteInPlace tests/gpg/Makefile.am --replace 'GNUPGHOME=$(abs_builddir)' "GNUPGHOME=$TMPDIR"
substituteInPlace tests/gpg/Makefile.am --replace ' ./' ' $(GNUPGHOME)/'
substituteInPlace tests/gpg/Makefile.am --replace ' private-keys-v1.d' ' $(GNUPGHOME)/private-keys-v1.d'
substituteInPlace tests/gpg/Makefile.am --replace 'echo disable-scdaemon' "( echo disable-scdaemon; echo extra-socket $TMPDIR/e; echo browser-socket $TMPDIR/b )"
substituteInPlace tests/json/Makefile.am --replace 'GNUPGHOME=$(abs_builddir)' "GNUPGHOME=$TMPDIR"
substituteInPlace tests/json/Makefile.am --replace ' ./' ' $(GNUPGHOME)/'
substituteInPlace tests/json/Makefile.am --replace ' private-keys-v1.d' ' $(GNUPGHOME)/private-keys-v1.d'
substituteInPlace tests/json/Makefile.am --replace ' openpgp-revocs.d' ' $(GNUPGHOME)/openpgp-revocs.d'
substituteInPlace tests/json/Makefile.am --replace 'echo disable-scdaemon' "( echo disable-scdaemon; echo extra-socket $TMPDIR/e; echo browser-socket $TMPDIR/b )"
```
Unfortunately putting `GNUPGHOME` for "gpg" and "json" tests leads to a conflict. There is no room for 2 extra characters in GNUPGHOME to move those into separate directories. The only remaining option is to either fix the tests or implement a cleanup. I'm not ready to pursue either of these options.
