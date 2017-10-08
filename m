From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnURL is being build with the wrong configure switches
Date: Sun, 08 Oct 2017 12:31:49 +0000
Message-ID: <30219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30219
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find the configure flags passed to gnurl in Nix curious.

Here is what I use in Guix, and how it is intended to be build:

https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/gnunet.scm?id=6a5f7af6fccb7681b5e1a9fbb1c772033081f8d3#n186

to paste the relevant parts:

```
    `(#:configure-flags '("--enable-ipv6" "--with-gnutls" "--without-libssh2"
                          "--without-libmetalink" "--without-winidn"
                          "--without-librtmp" "--without-nghttp2"
                          "--without-nss" "--without-cyassl"
                          "--without-polarssl" "--without-ssl"
                          "--without-winssl" "--without-darwinssl"
                          "--disable-sspi" "--disable-ntlm-wb"
                          "--disable-ldap" "--disable-rtsp" "--disable-dict"
                          "--disable-telnet" "--disable-tftp" "--disable-pop3"
                          "--disable-imap" "--disable-smtp" "--disable-gopher"
                          "--disable-file" "--disable-ftp" "--disable-smb")
```
You however pass:

```
  configureFlags = [
    "--with-zlib"
    "--with-gssapi"
    "--with-libssh2"
    "--with-libidn"
    "--with-libpsl"
    "--enable-ldap"
    "--enable-ldaps"
];
```

Which from my point of view results in a limited cURL, not gnURL as described on https://gnunet.org/gnurl

I'm considering to add an --enable-gnurl switch to configure (or try out the new "build just http" in combination with some other siwtches) so that I don't have to explicitly tell people how gnURL is supposed to be build.

As I don't contribute to Nix nor plan to, someone should fix this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30219
