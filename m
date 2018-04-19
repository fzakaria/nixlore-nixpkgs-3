From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable some imake builds on darwin
Date: Thu, 19 Apr 2018 22:48:12 +0000
Message-ID: <39173.c382903790@nixpkgs.nixlore.dev>
In-Reply-To: <39173@nixpkgs.nixlore.dev>
References: <39173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39173#issuecomment-382903790
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 The more general solution to the problem: The `xorg.imake` derivation features a command `xmkmf`, which generates these makefiles using `xorg.xorgcffiles`. This one in turn contains a file `lib/X11/config/darwin.cf`, hard coding:
```
# define CppCmd                 /usr/bin/cpp3
# define CppCmd                 /usr/bin/cpp
#define CcCmd                   /usr/bin/cc
#define CplusplusCmd            /usr/bin/c++
```
So if we patch the darwin.cf file, we can probably make a lot more  `imake`-based builds succeed on darwin.
