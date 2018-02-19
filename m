From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma: libQt5Qml segfault at startup
Date: Mon, 19 Feb 2018 15:19:22 +0000
Message-ID: <32577.c366723418@nixpkgs.nixlore.dev>
In-Reply-To: <32577@nixpkgs.nixlore.dev>
References: <32577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32577#issuecomment-366723418
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: This "breaks" SDDM but only because it changes the theme and probably messes with OCR-ability or something.  I was misled because for whatever reason QEMU is showing a black screen in both situations.

----------------------------------

Since folks seem to not be able to reproduce this reliably, here's a trivial change to `sddm.nix` that demonstrates the problem described in #35013:

https://github.com/dtzWill/nixpkgs/tree/feature/demonstrate-issue-35013

One-liner to invoke the test against this branch:
```console
$ NIX_PATH=nixpkgs=https://github.com/dtzWill/nixpkgs/archive/feature/demonstrate-issue-35013.tar.gz nix-build '<nixpkgs/nixos/tests/sddm.nix>' -A default
```
You've reproduced it if the test loops on OCR'ing the screen for the expected input.

The important part of the change is enabling plasma5, the other changes are just cleanup ("none" is now the default).

-----

I have not tried removing or inspecting my system's cache, but presumably the above demonstrates it's an issue beyond that?

Hopefully the above works for everyone so we can move forward resolving this issue :+1:
