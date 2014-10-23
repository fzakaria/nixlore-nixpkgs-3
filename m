From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Thu, 23 Oct 2014 01:15:30 +0000
Message-ID: <2689.c60180184@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-60180184
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haddock reporting 0.14.3 there is interesting. It eliminates a possibility of parse failure which is great. I think it is left to establish whether cabal actually generates the wrong version which Haddock then reports or whether Haddock somehow misreports.

I think if an OSX user could go into the build env of the (broken) GHC and execute the build up to the point where we're ready to install, checking the cabal-generated `.hs` files under `utils/haddock/dist` (or wherever GHC happens to put the build files, I think that's right) would help a lot. One would be looking for the version numbers cabal generates. It could probably be skipped right ahead to the Haddock part (manually setting `-DIN_GHC_TREE` with existing compiler but I don't know if that will make it manifest.
