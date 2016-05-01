From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make it easy to apply kernel patches
Date: Sun, 01 May 2016 00:14:14 +0000
Message-ID: <15095.c216004265@nixpkgs.nixlore.dev>
In-Reply-To: <15095@nixpkgs.nixlore.dev>
References: <15095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15095#issuecomment-216004265
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I suppose this would be a better/leaner implementation of the the `makeObject` function that I proposed above:

``` nix
  makeObject = rattrs:
    let
      construct = rattrs:
        fix (self: rattrs self // {
          override = f: construct (extends f rattrs);
        });
    in construct rattrs;
```
