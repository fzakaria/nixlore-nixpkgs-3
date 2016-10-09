From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-utils: 0.27 -> 0.29
Date: Sun, 09 Oct 2016 21:35:20 +0000
Message-ID: <17015.c252514284@nixpkgs.nixlore.dev>
In-Reply-To: <17015@nixpkgs.nixlore.dev>
References: <17015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17015#issuecomment-252514284
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @jokogr, sorry for dropping the ball on this. The issue I was identifying is it incorrectly replaced:

```
debug 1 "WARN: disk is larger than 2TB. additional space will go unused."
```

with:

```
debug 1 "WARN: disk is larger than 2TB. additional space will go unu/nix/store/r3m6xxf11rr65pyvfjslvj8lawpxjwi0-gnused-4.2.2/bin/sed."
```

I don't know if this was an issue before.
