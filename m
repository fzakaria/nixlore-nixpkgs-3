From: "toraritte" <toraritte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Specify Version of Package in Build Inputs
Date: Sat, 25 Sep 2021 02:47:19 +0000
Message-ID: <36266.c926999085@nixpkgs.nixlore.dev>
In-Reply-To: <36266@nixpkgs.nixlore.dev>
References: <36266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36266#issuecomment-926999085
X-GitHub-Login: toraritte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also found this [`configuration.nix`](https://github.com/JorelAli/nixos/blob/affe18abc5011b27722508be11b140bfcaa961a1/configuration.nix) (via [this post](https://eipi.xyz/blog/simple-single-package-pinning-on-nixos/)), where basically Nixpkgs is pinned multiple times depending on the required package version:

```nix
in let

  reallyOld = import (pkgs.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "083d0890f50c7bff87419b88465af6589faffa2e";
    sha256 = "13gldascq0wjifcpd8sh0rq0gx074x1n2ybx5mwq6hinjplgfi50";
  }) {};

  polybarPin = import (pkgs.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "9543e3553719894e71591c5905889fc4ffaa5932";
    sha256 = "0x86w7lxhfdchnqfan6fqpj6j09mjz2sq1plmbwchnqfjg37akfa";
  }) {};

  gMusicPin = import (pkgs.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "c1b3b6f8b22fe11b894c236bcfe6522c6a46dc5d";
    sha256 = "04i4iy26pa585bwy43487k27arigyrsdh6vv0khz5n58ixswgkfa";
  }) {};
```

(I haven't seen this mentioned explicitly, but this is a long thread, so I will be happy to delete this if wrong.)
