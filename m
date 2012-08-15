From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Perl package need to set DYLD_LIBRARY_PATH on OS X
Date: Wed, 15 Aug 2012 19:04:00 +0000
Message-ID: <102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this command on OS X 10.7 today:

```
sudo nix-env -iA nixpkgs.perlPackages.CompressRawZlib
```

It fails all of the tests, because the version of zlib it built with (Nix: 1.2.7) is not the version of zlib the tests find (OS: 1.2.5).

The hack was easy: I added the following to nixpkgs/pkgs/development/perl-modules/generic/build.sh, right before the call to perl Makefile.PL:

```
export DYLD_LIBRARY_PATH=/nix/store/8lb441lznfdn92aj8jl5gwq0xsg2kxmw-zlib-1.2.7/lib
```

However, this is something the package should be declaring.  I just don't know what that syntax should look like.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102
