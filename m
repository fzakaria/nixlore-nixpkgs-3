From: "akshaymankar" <akshaymankar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellSrc2nix: disallow substitutes
Date: Thu, 20 Oct 2022 14:39:05 +0000
Message-ID: <49829.c1285663846@nixpkgs.nixlore.dev>
In-Reply-To: <49829@nixpkgs.nixlore.dev>
References: <49829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49829#issuecomment-1285663846
X-GitHub-Login: akshaymankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointer, I ended up with this:

```nix
hself: hsuper: {
    haskellSrc2nix = args: (hsuper.haskellSrc2nix args).overrideAttrs(_old: {allowSubstitutes = true;});
}
```

But in all I gained almost no time for about 40 packages, so I removed it.

> However, I'm curious you are raising this question right now. Maybe it is related to https://github.com/NixOS/nixpkgs/pull/194753 that I'm trying to merge now?

I never had to pin so many packages in any of my other projects, so I never even noticed that substitutes were not allowed for this derivation. So, it is not related.
