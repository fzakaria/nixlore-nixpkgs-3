From: "mikesperber" <mikesperber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: On Darwin, build-use-chroot = true broken
Date: Wed, 28 Oct 2015 08:41:12 +0000
Message-ID: <10663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10663
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds consistently end in something like this:

```
dyld: Library not loaded: /usr/lib/libSystem.B.dylib
  Referenced from: /nix/store/kp4f6acmkhslpsy6zc9v2x7jzn9417b5-perl-5.20.1/bin/perl
  Reason: no suitable image found.  Did find:
    /usr/lib/libSystem.B.dylib: stat() failed with errno=1
    /usr/lib/libSystem.B.dylib: stat() failed with errno=1
```

This is mentioned in #9215 and #8363, but doesn't seem to have received much attention there.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10663
