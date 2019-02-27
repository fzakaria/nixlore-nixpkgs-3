From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.aplpy: init at 2.0.3
Date: Wed, 27 Feb 2019 00:04:45 +0000
Message-ID: <55711.c467666957@nixpkgs.nixlore.dev>
In-Reply-To: <55711@nixpkgs.nixlore.dev>
References: <55711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55711#issuecomment-467666957
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to reproduce this error on macOS with sandboxing, but I get a different error:

```
% nix-build -I. -A python3Packages.aplpy
these derivations will be built:
  /nix/store/x69p3bkr0dw7s04zvc1mnyh16qmsrxfb-python3.7-aplpy-2.0.3.drv
building '/nix/store/x69p3bkr0dw7s04zvc1mnyh16qmsrxfb-python3.7-aplpy-2.0.3.drv'...
unpacking sources
unpacking source archive /nix/store/kydlzzhjm9d9a838gqbnc50h7wdzk6fi-APLpy-2.0.3.tar.gz
dyld: Library not loaded: @rpath/CoreFoundation.framework/Versions/A/CoreFoundation
  Referenced from: /nix/store/yaxqbxpg4svc97ic2s01gqsd6d5209ar-gnutar-1.31/bin/tar
  Reason: no suitable image found.  Did find:
        /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation: file system sandbox blocked stat()
/nix/store/zchs18skjv75qg2iy0srwz1dvrrmfkv7-stdenv-darwin/setup: line 842: 83909 Abort trap: 6           tar xf "$fn"
do not know how to unpack source archive /nix/store/kydlzzhjm9d9a838gqbnc50h7wdzk6fi-APLpy-2.0.3.tar.gz
builder for '/nix/store/x69p3bkr0dw7s04zvc1mnyh16qmsrxfb-python3.7-aplpy-2.0.3.drv' failed with exit code 1
error: build of '/nix/store/x69p3bkr0dw7s04zvc1mnyh16qmsrxfb-python3.7-aplpy-2.0.3.drv' failed
```

Is this a bug in the `gnutar` package?
