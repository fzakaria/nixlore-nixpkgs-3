From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-packages: use older version of apply-refact with ghc-8.0.x
Date: Thu, 29 Jun 2017 16:01:55 +0000
Message-ID: <26896.c312012900@nixpkgs.nixlore.dev>
In-Reply-To: <26896@nixpkgs.nixlore.dev>
References: <26896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26896#issuecomment-312012900
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The needs of the Nix community are very diverse and it is very hard to predict what exactly other users will or won't find useful. Personally, I believe that we should support one compiler version at the time -- which is currently GHC 8.0.2 -- and that all packages in `haskellPackages` (which uses that compiler) should build. So, if you make a PR that modifies `configuration-hackage2nix.yaml` so that `apply-refact == 0.3.*` becomes the default version, that sounds like a good idea to me. Now, you *can* also add overrides for other compilers that switch their respective package set to a different version if you want to, but my impression is that those package sets aren't used much and therefore the effort might be wasted in the sense that nobody will ever try to install that package built with, say, ghc 7.10.x. Support for GHC 8.2.x might be more interesting, because at the time LTS 9.x comes out, that is going to become our new default compiler.
