From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Mon, 09 Sep 2019 14:10:01 +0000
Message-ID: <43795.c529493245@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-529493245
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ch1bo that is fantastic!

`static-haskell-nix` currently cares only about the ghc versions that are in nixpkgs. 8.6.5 is one of them, as is 8.8. Backporting to older ones would make it possible for projects that are on older Stackage LTS versions to also use `integer-openssl`, but I can't say whether it's worth it, as it may be easier for these projects to just upgrade to a newer LTS (or this may have happened automatically by the time your PR is merged).

So from my side, 8.6.5 would be enough backporting at least for the beginning and a full CI build of all Stackage executables.
