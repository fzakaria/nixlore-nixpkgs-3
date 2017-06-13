From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generic-stack-builder crashes with infinite recursion
Date: Tue, 13 Jun 2017 19:47:22 +0000
Message-ID: <26441.c308227653@nixpkgs.nixlore.dev>
In-Reply-To: <26441@nixpkgs.nixlore.dev>
References: <26441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26441#issuecomment-308227653
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to provide a `ghc` argument. [This line](https://github.com/NixOS/nixpkgs/blob/139b1377d4f9a8c943af79dd245ea9ecf6536567/pkgs/development/haskell-modules/generic-stack-builder.nix#L8) is supposed to make this unnecessary by providing a default `ghc`, but it's broken because `ghc ? ghc` ends up just referencing itself rather than the `ghc` binding from above (hence the infinite recursion).
