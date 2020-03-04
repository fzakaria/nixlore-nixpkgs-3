From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] satallax: fix build with GCC 9
Date: Wed, 04 Mar 2020 09:57:38 +0000
Message-ID: <81588.c594427530@nixpkgs.nixlore.dev>
In-Reply-To: <81588@nixpkgs.nixlore.dev>
References: <81588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81588#issuecomment-594427530
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To quote `gcc(1)`:

```
-fpermissive
    Downgrade some diagnostics about nonconformant code from errors to warnings.  Thus, using -fpermissive allows some nonconforming code to compile.
```

I'm wondering: is it really a good idea to allow nonconforming code to compile just to use a newer gcc? I may be totally wrong here, but I generally tried to find another solution if `-fpermissive` could've been used when I was fixing build regressions because of newer gcc versions. Also, gcc8 is still supported by upstream, so I don't think that it would hurt if we use gcc8 for now and wait for `satallax`-upstream to fix the issue.
