From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Sun, 23 Jul 2017 17:06:26 +0000
Message-ID: <27319.c317267320@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-317267320
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that's a good idea. Using `extend` outside of an overlay is a very common use case. Also, `haskellPackages` is not defined at the point where most people use it. They use `nixpkgs.haskellPackages`, but it's defined at `nixpkgs.haskell.packages.ghcXXX`. For people to extend as you suggest, they must know exactly which package set they're using and what to modify to propagate the changes correctly. That's non-composable, since a common use of overlays is to change the package set at `nixpkgs.haskellPackages`. Plus, it's still inconsistent. If you use `haskellPackages.override` from outside an overlay, all of the packages in the package set will still be based on the old package set, which is wrong.

Edit: spelling
