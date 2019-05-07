From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libressl: 2.9.0 -> 2.9.1
Date: Tue, 07 May 2019 21:28:15 +0000
Message-ID: <60925.r234770869@nixpkgs.nixlore.dev>
In-Reply-To: <60925@nixpkgs.nixlore.dev>
References: <60925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60925#pullrequestreview-234770869
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Unfortunately the Darwin failure seems legit: [Hydra #92909558](https://hydra.nixos.org/build/92909558) succeeded for `x86_64-darwin` but 2.9.1 fails with:

```
Undefined symbols for architecture x86_64:
  "_clock_gettime", referenced from:
      _app_timer_real in apps_posix.c.o
```

I assume that something in libressl's cmake build is getting confused and an otherwise correct `#ifdef` was triggered improperly, perhaps? But then there's the question of why it would even get to the link phase at all, since the lack of a function prototype should throw an error/warning instantly (maybe they define their own `clock_gettime` prototype?)
