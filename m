From: "bugaev" <bugaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Asymptote runtime problem in "three" module
Date: Wed, 01 Nov 2017 16:33:35 +0000
Message-ID: <31097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31097
X-GitHub-Login: bugaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Processing source files with Asymptote causes the following error message:
`/nix/store/glmsg7w2vviw30868cca6m1cdymvxh3l-asymptote-2.41/share/asymptote/three.asy: 2905.13: runtime:`
There is nothing after the colon in 

> 'runtime:'

The error condition is triggered by `draw((0,0,0)--(2,0,0), blue);` statement in the full listing of the input source file 'test.asy':

    import three;
    size(4cm,0);
    draw((0,0,0)--(2,0,0), blue);


### Steps to reproduce
    > su -
    nix-env -iA nixos.asymptote
    > exit
    asy test.asy

## Technical details

* System: 17.09pre113138.96457d26dd (Hummingbird)
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: 18.03pre118631.66b63d2f5a
* Sandboxing enabled: no

## Additional info
* Asymptote works as expected on NixOS 16.09.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31097
