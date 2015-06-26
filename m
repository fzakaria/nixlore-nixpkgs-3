From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Merge pure-darwin stdenv
Date: Fri, 26 Jun 2015 22:55:10 +0000
Message-ID: <8363.c115911762@nixpkgs.nixlore.dev>
In-Reply-To: <8363@nixpkgs.nixlore.dev>
References: <8363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8363#issuecomment-115911762
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building with a sandbox; this is what I see:

```
λ nix-build --version
nix-build (Nix) 1.9

λ nix-build ~/src/nixpkgs -A perl520 --option build-use-chroot true
these derivations will be built:
  /nix/store/zapn15agh177jlvbhrsvi8idc01sbb0n-perl-5.20.2.drv
building path(s) ‘/nix/store/9k8km7kz8m1ifk3wlsg28pvwqkrryprf-perl-5.20.2’
dyld: Library not loaded: /usr/lib/libiconv.2.dylib
  Referenced from: /nix/store/70k3xljbry6952xbwxhcflfkrh2ch0f9-bash-4.3-p39/bin/bash
  Reason: no suitable image found.  Did find:
        /usr/lib/libiconv.2.dylib: stat() failed with errno=1
        /usr/lib/libiconv.2.dylib: stat() failed with errno=1
builder for ‘/nix/store/zapn15agh177jlvbhrsvi8idc01sbb0n-perl-5.20.2.drv’ failed due to signal 5 (Trace/BPT trap: 5)
error: build of ‘/nix/store/zapn15agh177jlvbhrsvi8idc01sbb0n-perl-5.20.2.drv’ failed
```

Do I need to be using the unstable Nix package, or is 1.9 fine?

**Edit:** Oh, I see. That `bash` is (impurely) dynamically linked to the system libiconv, which it can't find in the sandbox. Guess I'll rebuild everything.
