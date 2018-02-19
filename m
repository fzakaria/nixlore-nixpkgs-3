From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] stdenv: inherit `src.meta` to allow moving most of `meta` into `src.meta`
Date: Mon, 19 Feb 2018 14:52:16 +0000
Message-ID: <35075.c366715667@nixpkgs.nixlore.dev>
In-Reply-To: <35075@nixpkgs.nixlore.dev>
References: <35075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35075#issuecomment-366715667
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Michael Raskin <notifications@github.com> writes:

> @oxij re: platform-specific downloads: so, what is your current opinion? `builtins.getAttr` and platform-indexed attrset of source information?

Generally, yes. But now I'm syntactically more inclined to something like
```
src = fetchWith fetchurl {
  license = licenses.whatever;
  ... other meta goes here ...
} {
  url = ...;
  hash = ...;
}

# and

src = fetchWithSystem fetchurl {
  ... meta goes here ...
} {
  x86_64-linux = {
    url = ...
    hash = ...
  };
  i686-linux = x86_64-linux;
  ... etc ...
}

# or, more modular,

src = fetchWith fetchurl {
  ... meta goes here ...
} (selectSystem rec {
  x86_64-linux = {
    url = ...
    hash = ...
  };
  i686-linux = x86_64-linux;
  ... etc ...
})

# in the last example `selectSystem` then has to generate another `meta` with `platforms`
```
I also want to either merge it or make it play nice with source selection from SLNOS (because its awesome), so I have not finalized the design yet.

Btw, I also want to fix `fetchgit` to produce the same hash as `fetchFromGitHub` most of the time by using `git-archive` (not by default at first, obviously).
