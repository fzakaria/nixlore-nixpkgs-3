From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Sun, 16 Sep 2018 17:30:45 +0000
Message-ID: <43833.c421800520@nixpkgs.nixlore.dev>
In-Reply-To: <43833@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#issuecomment-421800520
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically, on current staging, try this:

```
$ head -n1 $(nix-build -A icu.dev)/bin/icu-config
#!/bin/sh
```

This is true regardless of platform, so on Linux it'll be impure but not too bad, on macOS it's impure and breaks a bunch of other shit because `/bin/sh` is a turd.

This is because `HOST_PATH` doesn't seem to get the shell on it, so `patchShebangs` doesn't see `sh` when it issues `command -v sh` against it.

Edit: if you want to empathize, the reason I found this was because it indirectly led to a broken `Makefile` in texlive, and I was 😕and trying to figure out what the hell would break a `Makefile` consistently. Turns out `icu-config` uses `echo -n` which does the wrong thing in `/bin/sh` on macOS, and was putting newlines into a variable and causing syntax errors.
