From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdf-tools doesn't build epdfinfo binary
Date: Thu, 15 Feb 2018 19:03:28 +0000
Message-ID: <33296.c366028341@nixpkgs.nixlore.dev>
In-Reply-To: <33296@nixpkgs.nixlore.dev>
References: <33296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33296#issuecomment-366028341
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had a similar issue with `cask`. Using `emacsPackagesNg.cask` failed to install cask's `bin` directory. Investigation with `nix-shell ... -A emacsPackagesNg.cask` showed that the `installPhase`, which is defined in `pkgs/applications/editors/emacs-modes/cask/default.nix`, was actually not used but some other phase definition that looked like a general expression tailored to emacs packages.

I had to use `emacsPackages.cask` to achieve what I want.

So, I suspect that `emacsPackagesNg` does something non-obvious.
