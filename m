From: "woehr" <woehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add crosstool-ng package
Date: Thu, 26 Mar 2015 23:29:51 +0000
Message-ID: <6952.c86753388@nixpkgs.nixlore.dev>
In-Reply-To: <6952@nixpkgs.nixlore.dev>
References: <6952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6952#issuecomment-86753388
X-GitHub-Login: woehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated this pull request to only include the crosstool-ng package (and fixed it so that it is wrapped sufficiently to be run stand-alone). However, depending on what toolchain is being built, additional dependencies may need to be installed into the environment (e.g., perl to install linux kernel headers). Furthermore, builds may not be successful because sources aren't patched to work on nix (e.g., ct-ng downloads the Linux tarball which contains a Makefile that tries to invoke /bin/pwd).

There are two additional components that I can submit separate from the stand-alone ct-ng package (if desired):
1. A function that creates a cross-compiled toolchain derivation from a ct-ng config file. This function takes care of modifying ct-ng options to successfully build and install on nix (hopefully in a generic enough manner to work with any configuration). It also takes care of patching sources as necessary to build in a nix environment and only depends on files in the nix store.
2. Packages for arm v5, v6, and v7 toolchains based on the Arch Linux Arm ct-ng configurations (that use the above mentioned function to build successfully on nix).
