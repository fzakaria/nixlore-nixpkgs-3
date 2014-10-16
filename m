From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal builder and ghcWithPackages can't be mixed
Date: Thu, 16 Oct 2014 22:31:02 +0000
Message-ID: <4560.c59441351@nixpkgs.nixlore.dev>
In-Reply-To: <4560@nixpkgs.nixlore.dev>
References: <4560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4560#issuecomment-59441351
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that if we use makeWrapper with `--prefix PATH : ourGHCwrappergoeshere` some things _do_ behave properly so that's my own question answered I think.

I still wonder whether any occurence of `GHCGetPackages` in nixpkgs is justified as it means things installed imperatively get in the way and most likely break the program all together.
