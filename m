From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Moving Linux Kernels out of all-packages.nix
Date: Tue, 08 May 2018 22:37:10 +0000
Message-ID: <40190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40190
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Before I open a PR for this, I want to see opinions on this. Basically as part of cleaning up all-packages.nix, I would like to move all of the Linux kernels to their own attribute set. First some reasons for doing this:

- The kernels are pretty self-contained, not requiring many dependencies from all-packages.nix.
- There are lots of permutations of kernels (between official versions & patchsets like hardened it adds up). There should be ways to map these together & a separate file would make those changes easier.
- It’s a lot of lines that don’t make sense in all-packages.nix. Obviously this is not the only thing increasing the size of all-packages.nix, but it’s also an easy one to move.

Somes steps to mitigate fallout:

- Use recurseIntoAttrs to build everything in the “linuxKernels” attribute set on Hydra.
- Provide aliases for either all or most attributes moved from all-packages.nix

I hope this is a well liked proposal but it’s definitely fine to not do. My main fear is the longer we wait to do things like this the more and more all-packages.nix will continue to grow.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40190
