From: "oytunistrator" <oytunistrator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: installation problems: openssl -r parameter is invalid and illegal instruction
Date: Wed, 20 Jul 2016 08:13:19 +0000
Message-ID: <17122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17122
X-GitHub-Login: oytunistrator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Error 1: Installing with script -r parameter invalid. 
Error 2: I changed script removed validation lines but giving; "Illegal instruction: 4  $nix/bin/nix-store --init" error

Installation scripts doesnt work.
### Steps to reproduce

Error 1:

```
~ ⟩ curl https://nixos.org/nix/install | sh
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2590  100  2590    0     0    381      0  0:00:06  0:00:06 --:--:--   565
downloading Nix binary tarball for x86_64-darwin from 'https://nixos.org/releases/nix/nix-1.11.2/nix-1.11.2-x86_64-darwin.tar.bz2' to '/var/folders/g2/605lzb912fn6b8rfgtrw0brc0000gn/T/nix-binary-tarball-unpack.XXXXXXXXXX.0f5chd3y'...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 29.8M  100 29.8M    0     0   230k      0  0:02:12  0:02:12 --:--:--  360k
unknown option '-r'
options are
-c              to output the digest with separating colons
-d              to output debug info
-hex            output as hex dump
-binary         output in binary form
-sign   file    sign digest using private key in file
-verify file    verify a signature using public key in file
-prverify file  verify a signature using private key in file
-keyform arg    key file format (PEM or ENGINE)
-signature file signature to verify
-binary         output in binary form
-hmac key       create hashed MAC with key
-engine e       use engine e, possibly a hardware device.
-md5            to use the md5 message digest algorithm (default)
-md4            to use the md4 message digest algorithm
-md2            to use the md2 message digest algorithm
-sha1           to use the sha1 message digest algorithm
-sha            to use the sha message digest algorithm
-sha224         to use the sha224 message digest algorithm
-sha256         to use the sha256 message digest algorithm
-sha384         to use the sha384 message digest algorithm
-sha512         to use the sha512 message digest algorithm
-mdc2           to use the mdc2 message digest algorithm
-ripemd160      to use the ripemd160 message digest algorithm
sh: SHA-512 hash mismatch in 'https://nixos.org/releases/nix/nix-1.11.2/nix-1.11.2-x86_64-darwin.tar.bz2'; expected 0af3f2ca025fae9e026ce0ad53852d05faa0f11cf2a3be239d5dfec1a2c7f47cb9a43a17cd4c5894064fa9e99b444ab80b9ca0659011a21dc79269758c631ef6, got 
```

Error2:

```
Downloads ⟩ sh install 
downloading Nix binary tarball for x86_64-darwin from 'https://nixos.org/releases/nix/nix-1.11.2/nix-1.11.2-x86_64-darwin.tar.bz2' to '/var/folders/g2/605lzb912fn6b8rfgtrw0brc0000gn/T/nix-binary-tarball-unpack.XXXXXXXXXX.CaYeG3PF'...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 29.8M  100 29.8M    0     0   222k      0  0:02:17  0:02:17 --:--:--  165k
performing a single-user installation of Nix...
copying Nix to /nix/store..............................
initialising Nix database...
/var/folders/g2/605lzb912fn6b8rfgtrw0brc0000gn/T/nix-binary-tarball-unpack.XXXXXXXXXX.CaYeG3PF/unpack/nix-1.11.2-x86_64-darwin/install: line 61:  5897 Illegal instruction: 4  $nix/bin/nix-store --init
/var/folders/g2/605lzb912fn6b8rfgtrw0brc0000gn/T/nix-binary-tarball-unpack.XXXXXXXXXX.CaYeG3PF/unpack/nix-1.11.2-x86_64-darwin/install: failed to initialize the Nix database
```
## Technical details
- System: Darwin localhost.local 16.0.0 Darwin Kernel Version 16.0.0: Tue Jun 28 15:57:40 PDT 2016; root:xnu-3757.0.0.0.1~20/RELEASE_X86_64 x86_64

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17122
