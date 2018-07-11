From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zoom GUI is not shown
Date: Wed, 11 Jul 2018 18:52:03 +0000
Message-ID: <43350.c404273689@nixpkgs.nixlore.dev>
In-Reply-To: <43350@nixpkgs.nixlore.dev>
References: <43350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43350#issuecomment-404273689
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce this via:

```
nix run -f https://github.com/nixos/nixpkgs/archive/master.tar.gz -i \
-k HOME \
-k XDG_RUNTIME_DIR \
-k DISPLAY \
-k XAUTHORITY \
-k LD_LIBRARY_PATH \
zoom-us -c zoom-us
```

So there's some piece of the environment missing in the package.
