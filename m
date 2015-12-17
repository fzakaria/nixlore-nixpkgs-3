From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use fetchurlBoot in libressl
Date: Thu, 17 Dec 2015 18:57:20 +0000
Message-ID: <11653.c165547875@nixpkgs.nixlore.dev>
In-Reply-To: <11653@nixpkgs.nixlore.dev>
References: <11653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11653#issuecomment-165547875
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems kind of ugly to leak stdenv-linux bootstrap details into all-packages.nix. Can't this be done via an override in `pkgs/stdenv/linux/default.nix`? Or actually, why doesn't the line

```
overrides = pkgs: (overrides pkgs) // { fetchurl = thisStdenv.fetchurlBoot; };
```

in `pkgs/stdenv/linux/default.nix` take care of this?
