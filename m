From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation for Agda packages?
Date: Wed, 21 Dec 2016 19:31:50 +0000
Message-ID: <19434.c268617715@nixpkgs.nixlore.dev>
In-Reply-To: <19434@nixpkgs.nixlore.dev>
References: <19434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19434#issuecomment-268617715
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj and anyone who may be concerned in the future:

long ago I have implemented `agda` builder in nixpkgs; multiple libraries that existed at the time were also package; I do not know the state that is in but simply look for `agda` in `all-packages.nix`. With that, you write your package as `agda.mkDerivation` and depend on any of the libraries there. Then in your environment, all the packages you wanted (including stdlib) would be in AGDA_PACKAGE_PATH env var (already compiled).

Having said that, I have no idea what state it is in. Also the linked package manager thing above was not around at all when I wrote it: in fact nix was the first package manager which actually packaged Agda things AFAICT. Looking through the link, it makes me think that setting `agda2-include-dirs` to the value of the variable will no longer work. It may well need updating if you're interested in using it. It seems to me you're trying to use `agda-stdlib` from nixpkgs with the Agda package manager which was never intended.
