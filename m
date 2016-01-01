From: "jeaye" <jeaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add SSL support to slrn
Date: Fri, 01 Jan 2016 03:41:35 +0000
Message-ID: <12053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12053
X-GitHub-Login: jeaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

slrn in NixOS should absolutely support SSL. To do so, we follow http://slrn.sourceforge.net/docs/README.SSL which, unfortunately, is hosted on sourceforge. For those whose browsers prevent them from reading from SF, I'll supply the useful bits.

``` text
Compiling SLRN with SSL support
-------------------------------

To build slrn with SSL support, you must first obtain and install the
OpenSSL library from http://www.openssl.org.  Beware that some
countries may have import/export regulations concerning such software.
If you get arrested, do not call me!  Just as important, do not
contact me if you have trouble compiling OpenSSL --- I have nothing to
do with the development of OpenSSL.

After installing OpenSSL, configure slrn for SSL support, e.g.,

   ./configure --with-ssl

By default, OpenSSL will install itself in /usr/local/ssl.  If you
install it elsewhere, e.g., $HOME/ssl, then use:

   ./configure --with-ssl=$HOME/ssl

After compiling it, `slrn --version' should indicate SSL support.
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12053
base-commit: 365ed9e37ff3e978ff872e781a5c8cda399bc361
