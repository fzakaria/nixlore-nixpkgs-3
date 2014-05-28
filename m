From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add openra, C&C RTS engine
Date: Wed, 28 May 2014 16:07:49 +0000
Message-ID: <2030.c44428706@nixpkgs.nixlore.dev>
In-Reply-To: <2030@nixpkgs.nixlore.dev>
References: <2030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2030#issuecomment-44428706
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only original version (mesa wrapped) works for me.
 `libGL` is not in `LD_LIBRARY_PATH` for non-NixOS.

And when I set `LD_LIBRARY_PATH` to `/usr/lib64` (contains `libGL.so` from my distro):

```
`System.DllNotFoundException`:
    /nix/store/m74b53h270nlsp9zkhv6v074nydjc2h6-libgdiplus-2.10.9/lib/libgdiplus.so
```

Maybe I did something wrong with `mono`?
