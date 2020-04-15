From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: gpgme build broken
Date: Wed, 15 Apr 2020 00:00:32 +0000
Message-ID: <70996.c613739566@nixpkgs.nixlore.dev>
In-Reply-To: <70996@nixpkgs.nixlore.dev>
References: <70996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70996#issuecomment-613739566
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still relevant. The error I am getting is:

```
ImportError: dlopen(/private/tmp/nix-build-gpgme-1.13.1.drv-2/gpgme-1.13.1/lang/python/python3.7-gpg/lib.macosx-10.6-x86_64-3.7/gpg/_gpgme.cpython-37m-darwin.so, 2): Library not loaded: /nix/store/1cdj0q33r7vp79y6993ijpiwspml6hdn-gpgme-1.13.1/lib/libgpgme.11.dylib
  Referenced from: /private/tmp/nix-build-gpgme-1.13.1.drv-2/gpgme-1.13.1/lang/python/python3.7-gpg/lib.macosx-10.6-x86_64-3.7/gpg/_gpgme.cpython-37m-darwin.so
  Reason: image not found
```

In other words, tests are trying to load the library from `$out`, but it’s just the test phase, so the library is still not there.
