From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm: 6.0 -> 6.1
Date: Thu, 12 Nov 2015 11:08:02 +0000
Message-ID: <10972.c156075799@nixpkgs.nixlore.dev>
In-Reply-To: <10972@nixpkgs.nixlore.dev>
References: <10972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10972#issuecomment-156075799
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even odder is that it appears travis is not actually building version 6.1:

```
unpacking source archive /nix/store/s0f8fl3rqg329lwsbmds34zs5sfbwy90-dwm-6.1.tar.gz
source root is dwm-6.0
[...]
dwm build options:
CFLAGS   = -std=c99 -pedantic -Wall -Os -I. -I/usr/include -I/usr/X11R6/include -DVERSION="6.0" -DXINERAMA
```

Note that it says `source root is dwm-6.0` and `-DVERSION="6.0"`.

EDIT: not so odd, really: cached tarballs are resolved by src checksum, not src name, so if you don't change the checksum you get the old 6.0 archive.
