From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inaccesible info pages
Date: Sun, 06 Dec 2015 15:28:49 +0000
Message-ID: <11500.c162323694@nixpkgs.nixlore.dev>
In-Reply-To: <11500@nixpkgs.nixlore.dev>
References: <11500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11500#issuecomment-162323694
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The structure is defined within the info pages themselves, e.g. `as.info`:

```
INFO-DIR-SECTION Software development
START-INFO-DIR-ENTRY
* As: (as).                     The GNU assembler.
* Gas: (as).                    The GNU assembler.
END-INFO-DIR-ENTRY
```

All `info` does is merge those from a bunch of files.

We can patch `INFO-DIR-SECTION` lines if we want to. E.g. we can create
a post-install patch phase that rewrites those using information from,
e.g. `meta` of the derivation:

```
...
mkDerivation {
  ...
  meta = {
    ...
    section = "Compilers";
    ...
  };
}
```

Personally, I just search and navigate using index, but it can be done,
yes.
