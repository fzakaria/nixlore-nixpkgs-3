From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build 32-bit json-glib on machine with large XFS filesystem
Date: Sat, 07 Sep 2019 20:41:00 +0000
Message-ID: <68241.c529145285@nixpkgs.nixlore.dev>
In-Reply-To: <68241@nixpkgs.nixlore.dev>
References: <68241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68241#issuecomment-529145285
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried both https://github.com/glensc/ninja-build/commit/038593ef116a5b3fe57ad47407a165f0c6596701 and your fix, and they both somehow break ninja:

```
# /nix/store/a02ryg2b2ap4x6i17hjs8plfgzri2whl-ninja-1.9.0/bin/ninja
/nix/store/a02ryg2b2ap4x6i17hjs8plfgzri2whl-ninja-1.9.0/bin/ninja: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
```
