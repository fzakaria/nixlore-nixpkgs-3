From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: fix shebang lines for portability
Date: Sat, 29 Aug 2015 15:06:20 +0000
Message-ID: <9509.c135996664@nixpkgs.nixlore.dev>
In-Reply-To: <9509@nixpkgs.nixlore.dev>
References: <9509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9509#issuecomment-135996664
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a failure like this while running nox-review:

```
...
/nix/store/k96zxwnflh1zrai8q8v7jrm0x5rhgg01-builder.sh: /nix/store/cbd7r5sanbaar8m7jxqc4aqxwwv5jp11-nix-prefetch-git: /usr/bin/env: bad interpreter: No such file or directory
builder for ‘/nix/store/fv22vgnhm04csz24znrlbif6akmp0896-4do-libretro-47fee16.drv’ failed with exit code 126
```

This typically happens with chroot builds if the shebang is not patched. So I guess the scripts must be run through patchshebangs at build time for this to work.
