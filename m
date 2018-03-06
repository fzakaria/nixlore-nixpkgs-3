From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot upgrade Emacs' nix-mode via emacsWithPackages
Date: Tue, 06 Mar 2018 11:35:30 +0000
Message-ID: <36372.c370753390@nixpkgs.nixlore.dev>
In-Reply-To: <36372@nixpkgs.nixlore.dev>
References: <36372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36372#issuecomment-370753390
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My workaround looks [like this](https://github.com/tazjin/nixos-config/commit/602b8b4ef06341fad4b60bc946d7406cafb321f8) and is basically removing the nix-mode files from the Nix derivation.

I'm not sure what the actual solution to this should be - there seem to be two competing ways for Emacs packages to be installed, one that involves building them in isolation and adding them to Emacs' `load-path` and one that results in them being linked into the system-wide `site-lisp` folder. The latter seems to only be used by `password-store` and `nix`.

Either way it is probably sensible to remove that old nix-mode from the Nix derivation.
