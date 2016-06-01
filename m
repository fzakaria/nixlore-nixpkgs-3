From: "sirn" <sirn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Security.framework fails to access keychain on Darwin
Date: Wed, 01 Jun 2016 10:09:03 +0000
Message-ID: <15889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15889
X-GitHub-Login: sirn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Security.framework that were installed inside Nix could not access the keychain and cause packages that relies on SecureTransport on Mac OS X to fail (e.g. aria2 #15029, go #10875) with errors such as `-9808` (errSSLBadCert) or `-67674` (errSecMDSError).

The attached reduce test cases (see steps to reproduce), when compile under non-Nix-ified environment, `DarwinSecurityHandshake` will attempt to make a SSL handshake to example.com:443 and print a message, and `DarwinSecurityCerts` will read the certificate store and print the number of certs installed:

``` shell
$ clang -framework Security -framework CoreFoundation -o DarwinSecurityHandshake DarwinSecurityHandshake.c
$ clang -framework Security -framework CoreFoundation -o DarwinSecurityCerts DarwinSecurityCerts.c
$ ./DarwinSecurityHandshake
SSL handshake OK
$ ./DarwinSecurityCerts
SSL certificates available: 195
```

Both files will fail when compile under `nix-shell -p darwin.apple_sdk.frameworks.Security -p clang`:

``` shell
$ clang -framework Security -framework CoreFoundation -o DarwinSecurityHandshake DarwinSecurityHandshake.c
$ clang -framework Security -framework CoreFoundation -o DarwinSecurityCerts DarwinSecurityCerts.c
$ ./DarwinSecurityHandshake
SSL handshake error: -9808
$ ./DarwinSecurityCerts
SSL certificate retrieve error: -67674
```

However, it will pass when the Nix-compiled binaries are run under `root`:

``` shell
$ sudo ./DarwinSecurityHandshake
SSL handshake OK
$ sudo ./DarwinSecurityCerts
SSL certificates available: 193
```
### Steps to reproduce
1. Download reduced test cases from [Gist](https://gist.github.com/sirn/34dd38ff44201bc688486d2c45241e35)
2. Run `nix-shell -p darwin.apple_sdk.frameworks.Security -p clang` and compile it.
## Technical details
- System: Mac OS X 10.11.5 (Darwin Kernel Version 15.5.0: Tue Apr 19 18:36:36 PDT 2016; root:xnu-3248.50.21~8/RELEASE_X86_64 x86_64)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre83147.df89584

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15889
