From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Unset `GHC_PACKAGE_PATH` after `$buildPhase`
Date: Sun, 24 Aug 2014 19:49:48 +0000
Message-ID: <3721.c53204719@nixpkgs.nixlore.dev>
In-Reply-To: <3721@nixpkgs.nixlore.dev>
References: <3721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3721#issuecomment-53204719
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ghc binary itself is wrapped to look in $PATH to find the prefix of all the packages as far as I know. The problem only arises if a program doesn't use ghc-pkg/ghc but instead calls the GHC API directly, which we can't wrap. 

@Fuuzetsu yes, that seems exactly like the issue!
