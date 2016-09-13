From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: allow weston to build against unstable with --enable-rdp-compositor
Date: Tue, 13 Sep 2016 13:08:30 +0000
Message-ID: <18556.c246675220@nixpkgs.nixlore.dev>
In-Reply-To: <18556@nixpkgs.nixlore.dev>
References: <18556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18556#issuecomment-246675220
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm -1 on this.
Why are we building against a development version of freerdp?

This is probably caused by our patch to pkgconfig or an inapropriate pkgconfig file of `freerdp` that has

```
Requires.private: winpr2 libssl
```

which does not propagate the dependency for us. If there is another package that uses freerdp it will probably fail too.

To fix it I would either
- add `${prefix}/include/winpr2` to `includedir=` in `freerdp2.pc`, or
- add `winpr2` as `Requires:` in `freerdp2.pc`, or
- patch westons makefile to also depend on `winpr2`
