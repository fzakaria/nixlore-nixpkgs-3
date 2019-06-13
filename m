From: "pixelherodev" <pixelherodev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding pkgconfig as described in manual breaks kernel compilation with make
Date: Thu, 13 Jun 2019 07:26:41 +0000
Message-ID: <59929.c501583867@nixpkgs.nixlore.dev>
In-Reply-To: <59929@nixpkgs.nixlore.dev>
References: <59929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59929#issuecomment-501583867
X-GitHub-Login: pixelherodev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd agree that it's an upstream bug. Ran into this on my Gentoo system earlier, noticed something about those headers, and figured I'd chime in: they should be using
 ```
#if defined(blah)
```
instead of
```
#if blah
```

Relatively simple change, should fix the problem entirely.

Edit: I'll try to send a patch upstream tomorrow or Friday. Uh, that is, today or Friday. It's past midnight. Oops.
