From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bind update (9.12.4-P1) build failure on aarch64
Date: Sat, 27 Apr 2019 12:17:06 +0000
Message-ID: <60301.c487281340@nixpkgs.nixlore.dev>
In-Reply-To: <60301@nixpkgs.nixlore.dev>
References: <60301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60301#issuecomment-487281340
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could potentially disable atomics on aarch64. `./configure --help` gives me

```
…
  --enable-atomic         enable machine specific atomic operations
                          [default=autodetect]
…
```

I am trying with a conditional `--disable-atomic` just now.
