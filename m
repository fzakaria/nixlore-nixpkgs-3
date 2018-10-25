From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld.gold crashes or produces invalid executables when Musl is used as a libc
Date: Thu, 25 Oct 2018 13:32:47 +0000
Message-ID: <49071.c433052464@nixpkgs.nixlore.dev>
In-Reply-To: <49071@nixpkgs.nixlore.dev>
References: <49071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49071#issuecomment-433052464
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * https://www.openwall.com/lists/musl/2015/05/01/3

The thread mentions building with `-fPIE`, which is interesting because with `NIX_DEBUG=1` I'm seeing this in the log:

```
HARDENING: disabled flags: pie
HARDENING: Is active (not completely disabled with "all" flag)
HARDENING: enabling fortify
HARDENING: enabling stackprotector
HARDENING: enabling strictoverflow
HARDENING: enabling format
HARDENING: enabling pic
```

Which may be related? It's disabled on non-musl too, FWIW.
