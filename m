From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell generic bash completions break cross-compilation
Date: Fri, 10 Jun 2022 22:31:15 +0000
Message-ID: <49748.c1152779901@nixpkgs.nixlore.dev>
In-Reply-To: <49748@nixpkgs.nixlore.dev>
References: <49748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49748#issuecomment-1152779901
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of the overrides in nixpkgs seem to handle this.

You could define a function with the same name in the package set `pkgs/development/haskell-modules/make-package-set.nix`, and make its definition conditional so that it returns an empty string when cross.
Instead of `lib.generateOptparseApplicativeCompletion`, you'll call `super.generateOptparseApplicativeCompletion`.
