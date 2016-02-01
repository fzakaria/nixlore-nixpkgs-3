From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Kill SSL_CERT_FILE (aka fix openssl/curl config)
Date: Mon, 01 Feb 2016 15:51:44 +0000
Message-ID: <12748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12748
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenSSL is designed to trust the certificates located in "${openssl}/etc/ssl/cert.pem".
NixOS on the other uses /etc/ssl/certs/ca-certificates.crt as its trusted root CAs.

By symlinking "${openssl}/etc/ssl/cert.pem" to "/etc/ssl/certs/ca-certificates.crt",
we fix all the applications that rely on openssl defaults certificates.
This is not trivial as it includes git, curl, python, php, and more.

Doing this, we can also get rid of the annoying SSL_CERT_FILE previously defined in the global environment.
This variable will revert to being a simple mean to override the default store location.

Using "/etc/ssl/certs/ca-certificates.crt" as the system trusted certificates
is a sensible path already taken in GnuTLS (see #8121).
This is also what is done by other distros like ArchLinux or Debian.

This PR fixes openssl and curl to use the default system trusted certificates.

I tested openssl, curl, git, git-send-email.
Any help is welcome in testing other packages.
We cannot however test everything affected by the removal of the SSL_CERT_FILE environment variable.

Some issues/details remain:
- [ ] We should use some config variable instead of the hardcoded string.
- [ ] That config variable should probably reside in stdenv to account for other OS's/distros.
- [ ] Some packages use SSL_CERT_FILE as a bad mean to a good end.
    Removing nixpkgs/pkgs/development/perl-modules/lwp-protocol-https-cert-file.patch may not be the best thing to do.
- [ ] Maybe split the commit into smaller commits ?

Closes #12628, #8486, #10875, #8247, #8534, #10703
Related #8867, #3382

cc: @edolstra, @vcunat, @zimbatm, @4levels and maybe others.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12748
base-commit: a7b7ac8bfb948f05c8956f8de23d806fb7686438
