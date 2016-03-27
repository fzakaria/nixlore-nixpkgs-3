From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Sun, 27 Mar 2016 20:31:23 +0000
Message-ID: <10851.c202141550@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-202141550
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mathnerd314 

Reading the dependencies from the nix-store should at best be a validation phase, not something which is part of the nix expression.

If reading from the nix-store is part of the building process, then you are not able to predict which output path you will have ahead of time.  Which means that we no longer have one phase to register the derivations, and one phase the realize the derivations.

This branch does that statically, thus we can predict the `outPath` ahead of the build, and even for the patched packages.

Now image the following scenario:
- We have 2 computers, A and B.
- Computer A compute the hashes, build and patch all the packages.
- Computer A runs a garbage collector, and remove all the old packages.
- Computer B compute the hashes, ...
  1. build the packages, and patch all packages.
  2. download the patched packages from A.

If you are unable to predict the `outPath` ahead of time, you cannot request other computers about the packages that you have already build.  On the other hand, if you are able to compute the `outPath` ahead of time, then you can just pull all the patched packages from another computer.
