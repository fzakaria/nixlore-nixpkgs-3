From: "otwieracz" <otwieracz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenSSL version problem with multiple packages
Date: Tue, 29 Mar 2016 19:24:36 +0000
Message-ID: <14306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14306
X-GitHub-Login: otwieracz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info
```
[otwieracz@odyssey:~]$ uname -a
Linux odyssey 4.4.5 #1-NixOS SMP Wed Mar 9 23:35:58 UTC 2016 x86_64 GNU/Linux

[otwieracz@odyssey:~]$ nixos-version
16.09.git.1c10d2c (Flounder)

[otwieracz@odyssey:~]$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09.git.1c10d2c"

[otwieracz@odyssey:~]$ nix-env --version
nix-env (Nix) 1.11.2

```
## Describe your issue here

If some package is build again different OpenSSL version, it will be unable to locate certificates and perform successful verification.
### Steps to reproduce
```
[otwieracz@odyssey:/nix/store/a4i4fd8cc6p69vjp00bqa5zg9hsifq1j-isync-1.2.1/bin]$ ldd mbsync | grep ssl
    libssl.so.1.0.0 => /nix/store/ik8d2g12y2hj5y4k32ca3cgm53v3h0va-openssl-1.0.1q/lib/libssl.so.1.0.0 (0x00007f4453abe000)
    libcrypto.so.1.0.0 => /nix/store/ik8d2g12y2hj5y4k32ca3cgm53v3h0va-openssl-1.0.1q/lib/libcrypto.so.1.0.0 (0x00007f44536d1000)

[otwieracz@odyssey:/nix/store/a4i4fd8cc6p69vjp00bqa5zg9hsifq1j-isync-1.2.1/bin]$ /nix/store/ik8d2g12y2hj5y4k32ca3cgm53v3h0va-openssl-1.0.1q/bin/openssl s_client -connect myhostna.me:993 | grep -i 'verify return code' > /dev/null
depth=1 C = US, O = Let's Encrypt, CN = Let's Encrypt Authority X3
verify error:num=20:unable to get local issuer certificate
verify return:0

[otwieracz@odyssey:/nix/store/a4i4fd8cc6p69vjp00bqa5zg9hsifq1j-isync-1.2.1/bin]$ realpath $(which openssl)
/nix/store/9rz8gxhzf8sw4kf2j2f1grr49w8zx5vj-openssl-1.0.1r/bin/openssl

[otwieracz@odyssey:/nix/store/a4i4fd8cc6p69vjp00bqa5zg9hsifq1j-isync-1.2.1/bin]$ /nix/store/9rz8gxhzf8sw4kf2j2f1grr49w8zx5vj-openssl-1.0.1r/bin/openssl s_client -connect myhostna.me:993 | grep -i 'verify return code' > /dev/null
depth=2 O = Digital Signature Trust Co., CN = DST Root CA X3
verify return:1
depth=1 C = US, O = Let's Encrypt, CN = Let's Encrypt Authority X3
verify return:1
depth=0 CN = myhostna.me
verify return:1

[otwieracz@odyssey:/nix/store/a4i4fd8cc6p69vjp00bqa5zg9hsifq1j-isync-1.2.1/bin]$ SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt /nix/store/ik8d2g12y2hj5y4k32ca3cgm53v3h0va-openssl-1.0.1q/bin/openssl s_client -connect myhostna.me:993 | grep -i 'verify return code' > /dev/null
depth=2 O = Digital Signature Trust Co., CN = DST Root CA X3
verify return:1
depth=1 C = US, O = Let's Encrypt, CN = Let's Encrypt Authority X3
verify return:1
depth=0 CN =  myhostna.me
verify return:1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14306
