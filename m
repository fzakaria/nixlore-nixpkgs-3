From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive.combine: use your own packages
Date: Mon, 15 Aug 2016 20:27:01 +0000
Message-ID: <17748.c239918484@nixpkgs.nixlore.dev>
In-Reply-To: <17748@nixpkgs.nixlore.dev>
References: <17748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17748#issuecomment-239918484
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So in this simple case it'll probably be like:

``` nix
let
  myPackages.pkgs = [(
    ./path/to/my/directory // { pname = "foo"; tlType = "run"; version = "bar"; }
  )];
```
