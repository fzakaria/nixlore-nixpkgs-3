From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses6: 20171125 -> 6.1
Date: Wed, 21 Feb 2018 15:16:41 +0000
Message-ID: <34477.c367359351@nixpkgs.nixlore.dev>
In-Reply-To: <34477@nixpkgs.nixlore.dev>
References: <34477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34477#issuecomment-367359351
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, interesting. Do you happen to know this build failure could be avoided with that? (It started happening ever since I couldn't figure how to get ncurses5 compiling on gcc7 and switched to "--with-abi-version=5" instead on the gcc-7 branch).

Yes! rogue is the one I remember, there was another but I don't remember.

From a random local patch:

```
NIX_CFLAGS_COMPILE = [ "-DNCURSES_INTERNALS=1" ];
```

also: https://trac.macports.org/ticket/54171 .

Oh hey, the other one was "squishyball".  Not sure if needed on current nixpkgs.

See: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=860334
