From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.MojoliciousPluginOpenAPI: init at 2.17
Date: Sun, 20 Oct 2019 15:16:37 +0000
Message-ID: <71377.c544261659@nixpkgs.nixlore.dev>
In-Reply-To: <71377@nixpkgs.nixlore.dev>
References: <71377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71377#issuecomment-544261659
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on macos (10.13):

```
building '/nix/store/h6jgxr0k1xa5p6hcrd7gj1mhkgvs0jlq-perl5.28.2-Net-IDN-Encode-2.500.drv'...
unpacking sources
unpacking source archive /nix/store/1j5xcpb25i1i7hc60gccimnfr72b5z3p-Net-IDN-Encode-2.500.tar.gz
source root is Net-IDN-Encode-2.500
setting SOURCE_DATE_EPOCH to timestamp 1538785687 of file Net-IDN-Encode-2.500/t/xtra_pp.t
patching sources
configuring
patching ./eg/hello_idn_email.pl...
patching ./eg/hello_idn.pl...
Checking if your kit is complete...
Looks good
Generating a Unix-style Makefile
Writing Makefile for Net::IDN::Encode
Writing MYMETA.yml and MYMETA.json
no configure script, doing nothing
building
ld: unknown option: -mmacosx-version-min=10.12
Warning: ExtUtils::CBuilder not installed or no compiler detected
Proceeding with configuration, but compilation may fail during Build

Created MYMETA.yml and MYMETA.json
Creating new 'Build' script for 'Net-IDN-Encode' version '2.500'
Building Net-IDN-Encode
Error: no compiler detected to compile 'lib/Net/IDN/Punycode.c'.  Aborting
builder for '/nix/store/h6jgxr0k1xa5p6hcrd7gj1mhkgvs0jlq-perl5.28.2-Net-IDN-Encode-2.500.drv' failed with exit code 255
```
