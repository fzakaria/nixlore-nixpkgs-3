From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildGoPackage: move `goDeps` from `JSON` to `nix`
Date: Thu, 11 Aug 2016 07:33:40 +0000
Message-ID: <17254.c239091834@nixpkgs.nixlore.dev>
In-Reply-To: <17254@nixpkgs.nixlore.dev>
References: <17254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17254#issuecomment-239091834
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try to get rid of the `libs.json` from master in a separate PR for tomorrow.

@zimbatm if I convert current `deps.json` to nix it will look like this:

```
[
  {
    goPackagePath = "bitbucket.org/ww/goautoneg";
    fetch = {
      type = "hg";
      url = "bitbucket.org/ww/goautoneg";
      rev = "75cd24fc2f2c2a2088577d12123ddee5f54e0675";
      sha256 = "19khhn5xhqv1yp7d6k987gh5w5rhrjnp4p0c6fyrd8z6lzz5h9qi";
    };
  }
  {
    goPackagePath = "golang.org/x/crypto";
    fetch = {
      type = "git";
      url = "https://go.googlesource.com/crypto"
      rev = "1f22c0103821b9390939b6776727195525381532";
      sha256 = "1acy12f396sr3lrnbcnym5q72qnlign5bagving41qijzjnc219m";
    };
  }
]
```

I also showed more _pure_ version before in [this comment](https://github.com/NixOS/nixpkgs/pull/17254/#issuecomment-236518698) that will require a lot more stuff to be done as nix utility function.
So the main question is: do we want to have an advanced godeps like function in nix at the end? If so, is it worth do convert current `deps.json` to simple NIXON as a intermediate step?
