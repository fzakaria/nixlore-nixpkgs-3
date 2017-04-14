From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cross-compilers should be supported better/more available
Date: Fri, 14 Apr 2017 17:44:31 +0000
Message-ID: <24899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24899
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently there’s close to none support for crosscompilation from nixos. It is very inconvenient.

I feel like Nix has a lot of potential here. Adding cross-compilers could be as simple as:

```
let myCrossTargets =  ["x86_64-pc-windows-gnu" "mips-unknown-linux-gnu" ...] in
  pkgs = { 
    gcc.crossTargets = myCrossTargets;
    rustNightly.rustc.crossTargets = myCrossTargets;
    clang.crossTargets = myCrossTargets;
    etc etc
  };
```

especially painful are the gcc crosscompilation toolchains, so if nix supported this use-case, it would be hella awesome.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24899
