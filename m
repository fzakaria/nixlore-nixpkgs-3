From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages: Apply packageOverrides package-by-package
Date: Sun, 23 Aug 2015 21:50:18 +0000
Message-ID: <9400.c133942374@nixpkgs.nixlore.dev>
In-Reply-To: <9400@nixpkgs.nixlore.dev>
References: <9400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9400#issuecomment-133942374
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a sees the new b. Here's the fragment I used to test mergeFuncs:

```
let
  x = m: with m; { a = false; b = ! a; d = ! c ; e = (b == d) != e; f = e != g; qx = with m.qx; { a = true; b = ! a; }; };
  overrider = n: with n; { b = ! b; c = a; e = ! b; g = a; qx = with n.qx; { b = ! b; c = b; }; };
in mergeFuncs x overrider
# output: { a = false; b = false; c = false; d = true; e = true; f = true; g = false; qx = { a = true; b = true; c = true; }; }
```
