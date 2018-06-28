From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove legacy cross, add aliases
Date: Thu, 28 Jun 2018 19:30:18 +0000
Message-ID: <42060.c401147129@nixpkgs.nixlore.dev>
In-Reply-To: <42060@nixpkgs.nixlore.dev>
References: <42060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42060#issuecomment-401147129
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's okay. The same thing will happen when trying any other cross libc. Eventually we want to make libc just an ordinary library but there is still too much dependence on the compiler.

You should be able to do:

```
nix-build -A pkgsCross.avr-atmel.avrlibc
```

(I think it will fail at some point though).
