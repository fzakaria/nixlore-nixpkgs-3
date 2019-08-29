From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Thu, 29 Aug 2019 20:00:13 +0000
Message-ID: <65041.c526338435@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-526338435
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gone ahead and pushed up the latest changes, pytorch-1.2.0 is fully functional! Note that this is still blocked by #61347 and I can squash the commits if desired, but this PR now touches openmpi (adding cuda support to it) and magma (adding mkl support to it).

Final notes:
- I've added a `cudaArchList` because of notes above regarding sandboxing -- this should allow users to test on the latest gpu hardware without waiting for this package. The arch lists haven't been vetted and I just notice a minute ago that cuda-9 was broken, so I've split it up into -9 and -10 versions. This logic feels dirty.
- I've added `dev` outputs -- this is a quick hack that gives users like hasktorch (@tscholak) the generated C/C++ backend (thanks @cleverca22!). I haven't tested this, but you have to use python36Packages.callPackage ([example here](https://github.com/stites/pytorch-world/blob/master/release.nix#L22)). There's probably a better way to do this (possibly promoting pytorch to top-level and using the "Adjust Build Options" instructions).
- Because the original derivation mutates numpy via passthrough, it is very easy to get a "duplicate numpy package found." I am thinking it would be safer to assert `numpy.blasImplementation == "mkl"` if mklSupport is present, but I also used the same trick for magma-mkl support and openmpi-cuda support, so ¯\_(ツ)_/¯. 

This is ready for review. Again, not sure if I need to squash all of this or split up the PR into parts. Because I just found out how to properly support cuda-9, [cachix binaries are pending](https://pytorch-world.cachix.org/) -- I'll comment one last time to ping folks who want to test-drive this (although only the vanilla cuda-9 build is in there).
