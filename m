From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Atom fails to launch with `Module did not self-register
Date: Wed, 13 Jul 2016 13:16:55 +0000
Message-ID: <16888.c232351368@nixpkgs.nixlore.dev>
In-Reply-To: <16888@nixpkgs.nixlore.dev>
References: <16888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16888#issuecomment-232351368
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For completeness, let's link #15267 .
I would also be interested in a fix for this, as any Atom past 1.6.2 has been unusable for me.

Btw, @mythmon if you need some version of Atom, this will work:

```
( lib.overrideDerivation atom (attrs: {
      name = "atom-1.6.2";
      src = fetchurl {
        url = "https://github.com/atom/atom/releases/download/v1.6.2/atom-amd64.deb";
        sha256 = "1kl2pc0smacn4lgk5wwlaiw03rm8b0763vaisgp843p35zzsbc9n";
        name = "atom-1.6.2.deb";
      };
}))
```
