From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document haskell package update process
Date: Fri, 21 Apr 2017 11:22:16 +0000
Message-ID: <24849.c296165732@nixpkgs.nixlore.dev>
In-Reply-To: <24849@nixpkgs.nixlore.dev>
References: <24849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24849#issuecomment-296165732
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the policy/procedure on backporting new packages to 17.03?

I just copy the entire state of 

 - pkgs/development/haskell-modules, 
 - pkgs/development/compilers/ghc*, 
 - pkgs/development/tools/haskell, and 
 - pkgs/top-level/haskell-packages.nix

from master into the release branch. Doing so usually requires a subsequent period of intense attention to build errors on Hydra, though.
