From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "haskellPackages.extend" and "haskellPackages.override" are incompatible
Date: Thu, 15 Jun 2017 16:51:34 +0000
Message-ID: <26561.c308800775@nixpkgs.nixlore.dev>
In-Reply-To: <26561@nixpkgs.nixlore.dev>
References: <26561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26561#issuecomment-308800775
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`callPackage`'s `override` does a different thing than `extend`. `override` allows you to change the arguments that `callPackage` provides to the package, while `extend` allows you to coherently change fields of the resulting package. In `haskellPackages`, the most common argument overridden was the similarly named `overrides` field, ~~which is now just worse than `extend`~~ (not really; see below). But as an example: you can use `override` to change the `all-cabal-hashes` that `callHackage` will use, but you cannot do this with `extend`.
