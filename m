From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-mtl-2.2.1 doesn't build
Date: Thu, 21 Aug 2014 11:35:33 +0000
Message-ID: <3708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3708
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Here](http://hydra.nixos.org/build/12755457) is a failing hydra build.

The interesting part of the log:

```
Configuring mtl-2.2.1...
Setup: At least the following dependencies are missing:
transformers ==0.4.*
```

So my guess would be to use `transformers_0_4_1_0` instead of `transformers` at the [buildInputs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/haskell/mtl/2.2.1.nix#L9)

Best,
Sven

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3708
