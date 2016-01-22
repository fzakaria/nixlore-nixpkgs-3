From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] types: added someOf
Date: Fri, 22 Jan 2016 09:15:53 +0000
Message-ID: <12534.c173856243@nixpkgs.nixlore.dev>
In-Reply-To: <12534@nixpkgs.nixlore.dev>
References: <12534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12534#issuecomment-173856243
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As answered on the mailing list, it's probably better to use addCheck for that or going even further, like (untested):

``` nix
let
  fcitxPlugin = types.package // {
    name = "fcitx plugin";
    check = x: types.package.check x && elem x.name [ "mozc..." "hangul..." ];
  };
in types.listOf fcitxPlugin
```

... note that I'm using `x.name` instead of just `x` to avoid fully unboxing `x`.

That way you should have an error message that the value is not a `fcitx plugin` instead of something weird :-)
