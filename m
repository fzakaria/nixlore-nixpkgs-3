From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Emacs packages
Date: Fri, 18 Dec 2015 19:31:34 +0000
Message-ID: <11750.c165877807@nixpkgs.nixlore.dev>
In-Reply-To: <11750@nixpkgs.nixlore.dev>
References: <11750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11750#issuecomment-165877807
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some problems I found till now:

1) Generated things require a lot more stuff to build. Why?

   Can be seen by introspecting the output of (in zsh syntax):

   $ diff -Nua <(nix-store -qR $(nix-store -q --deriver `nix-build -A emacsPackagesNg.anzu`) ) \
               <(nix-store -qR $(nix-store -q --deriver `nix-build -A emacsPackagesNg.melpaPackages.anzu`) )

   most of those seem to derive from Mozilla's nss:

   $ nix-store -q --requisites /nix/store/*-nss-cacert-3.21.drv

2) Generated things do `fetchgit` where `fetchFromGitHub` is
   possible, which is considerably slower.

3) There seem to be some confusion with `fetchgit`, e.g.:

   $ nix-build -A emacsPackagesNg.melpaPackages.helm
   these derivations will be built:
     /nix/store/y8mgyk0wnhpnkd4n45bkcxrp6w30ax48-helm-97e8ffa.drv
     /nix/store/506xl9ddr92kx6pqbhrwc16g8zihnnzj-emacs-helm-core-1.9.0.drv
     /nix/store/f8hkxsz9175nwxspmj024m1dpb5i6rkk-emacs-helm-1.9.0.drv
   building path(s) ‘/nix/store/di46ixjqf8pa61c4in3d15zxxkb6yns5-helm-97e8ffa’
   exporting git://github.com/emacs-helm/helm.git (rev 97e8ffaed3c5959e9c16e7a0e45cc0702218b2cc) into /nix/store/di46ixjqf8pa61c4in3d15zxxkb6yns5-helm-97e8ffa
   Initialized empty Git repository in /nix/store/di46ixjqf8pa61c4in3d15zxxkb6yns5-helm-97e8ffa/.git/
   fatal: Invalid refspec '+refs/tags/v1.9.0^{}'

   it then continues the fetch, but this error seems suspicious.
