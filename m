From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [wip] meson: append new items to the original rpath
Date: Wed, 08 Nov 2017 21:47:49 +0000
Message-ID: <31228.c342971409@nixpkgs.nixlore.dev>
In-Reply-To: <31228@nixpkgs.nixlore.dev>
References: <31228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31228#issuecomment-342971409
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, you are right:

```
/tmp/nix-build-deja-dup-36.3.drv-1
└── deja-dup-36.3
   ├── build
   │  ├── deja-dup
   │  │  ├── deja-dup
   │  │  ├── monitor
   │  │  │  └── deja-dup-monitor
   │  │  └── widgets
   │  │     └── libwidgets.so
   │  └── libdeja
   │     ├── libdeja.so
   │     └── tools
   │        └── duplicity
   │           └── libduplicity.so
   └── deja-dup
      └── // source code
```

Since meson does not support building in the source directory, would it make sense to modify meson to produce installable tree right in the build directory? Then the linker would use add `$ORIGIN/../lib/deja-dup` to the rpath correctly.

I would rather not move the internal libraries to lib, too many of moving pieces.

----

I see the line in master: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/meson/default.nix#L21-L23
