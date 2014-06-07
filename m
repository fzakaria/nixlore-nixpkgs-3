From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add MacVim
Date: Sat, 07 Jun 2014 19:37:40 +0000
Message-ID: <2856.c45419164@nixpkgs.nixlore.dev>
In-Reply-To: <2856@nixpkgs.nixlore.dev>
References: <2856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2856#issuecomment-45419164
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens Thanks for the tip. Here's the output of `DYLD_PRINT_LIBRARIES=1 $(nix-build . -A macvim)/bin/vim -u NONE 2>dyld.log`:
https://gist.github.com/cstrahan/784935cd162587b2390b

The relevant bits are as follows:

```
dyld: loaded: /System/Library/Frameworks/Tcl.framework/Versions/8.5/Tcl
dyld: loaded: /usr/lib/libpython2.7.dylib
dyld: loaded: /usr/local/lib/libluajit-5.1.dylib
```

That explains why those interfaces worked. I still don't know why perl failed to load, despite being listed in `otool -l ...`.
