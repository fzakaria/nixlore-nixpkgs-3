From: "bbenoist" <bbenoist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] World of Goo!
Date: Thu, 18 Oct 2012 18:05:30 +0000
Message-ID: <159.c9574647@nixpkgs.nixlore.dev>
In-Reply-To: <159@nixpkgs.nixlore.dev>
References: <159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159#issuecomment-9574647
X-GitHub-Login: bbenoist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nice, thanks for the info!

```
arch = if stdenv.system == "x86_64-linux" then "x64"`
`         else if stdenv.system == "i686-linux" then "x86"`
         else "";
```

It should to be a good solution as long as there is an assertion for other possible values for stdenv.system. It doesn't seems to be the case in [pkgs/games/oilrush/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/oilrush/default.nix) is it normal? What would happens if someone tries to use it on a `powerpc-darwin` which is documented as a supported platform [here](http://hydra.nixos.org/build/3216641/download/1/manual/#idp144976) and [here](http://hydra.nixos.org/build/3216641/download/1/manual/#ssec-derivation) ?
