From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document what .cc means
Date: Wed, 09 Nov 2016 01:00:49 +0000
Message-ID: <20270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20270
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I have a Haskell project I'm building with Stack and the corresponding nix helper `haskell.lib.buildStackProject` (similar to [this one here](https://github.com/tweag/sparkle/blob/17c04630642c4266c228a604e07a8e814961d620/shell.nix#L13).

My project doesn't build unless in the `buildInputs` I specify `gcc5`; if not, it complains that that things like `m` (from `libm`) are missing. So far so good.

My project also doesn't build unless I add `gcc5.cc`.

Where is this `.cc` attribute declared? I cannot find it in [`nixpkgs/pkgs/development/compilers/gcc/5/default.nix `](https://github.com/NixOS/nixpkgs/blob/5de2857a54b74907b4817203dc31f2deb12a9d45/pkgs/development/compilers/gcc/5/default.nix).

Also, what does `.cc` mean? "C compiler"? If so, why does adding `gcc5.cc` ensure that my binary links correctly against `libstdc++.so`? Does `cc` stand for C++ (as in the `.cc` file extension) after all?

Finally, my project also doesn't build unless I add `gfortran.cc`. Now what does `.cc` mean in this case?

I've checked the Nix, Nixos, and Nixpkgs manuals and couldn't find any reference to `.cc`.

It would be nice if you could answer these questions for me, and maybe we can add some appropriate documentation so that it's clear in general. Thank you!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20270
