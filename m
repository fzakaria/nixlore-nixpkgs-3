From: "mboes" <mboes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add library function for building Stack projects.
Date: Sun, 17 Jan 2016 20:30:15 +0000
Message-ID: <11687.c172378119@nixpkgs.nixlore.dev>
In-Reply-To: <11687@nixpkgs.nixlore.dev>
References: <11687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11687#issuecomment-172378119
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added a new section to the user guide regarding this. Furthermore, I updated the existing section discussing what to do when Stack complains about a missing system library.

As for the name, I submit that `haskell.buildStackProject` is more consistent with the established jurisprudence than `haskell.lib.*`. This function is not a short utility function in the sense of the other functions found in `pkgs/development/haskell-modules/lib.nix`. It's a wrapper around `mkDerivation` that plays the same role as `perl.buildPerlPackage`, `python.buildPythonPackage` or `rPackages.buildRpackage`, so I thought that this function should be similarly placed in the attribute hierarchy. I did rename the file name though, from `pkgs/build-support/haskell/stack.nix` next to where `buildRustPackage` is defined, to `pkgs/development/haskell-modules/generic-stack-builder.nix`.

I don't know if that's a better place.
