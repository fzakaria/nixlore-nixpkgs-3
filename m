From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gfortran wrapper adds a number of unused arguments on Darwin
Date: Wed, 05 Sep 2018 10:27:11 +0000
Message-ID: <46044.c418680845@nixpkgs.nixlore.dev>
In-Reply-To: <46044@nixpkgs.nixlore.dev>
References: <46044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46044#issuecomment-418680845
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 [suggested the following fix](https://discourse.nixos.org/t/remove-command-line-option-from-the-gfortran-wrapper/889/3) for packages that use `gfortran` and `clang` on Darwin:

```nix
stdenv.mkDerivation {
  # ...
  NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.cc.isClang
    "-Wno-unused-command-line-argument";
}
```

Could this be implemented in the wrapper itself rather than in each package that uses the wrapper?
