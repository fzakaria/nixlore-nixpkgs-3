From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flip arguments in `haskell.lib`
Date: Sun, 30 Aug 2020 09:04:01 +0000
Message-ID: <37177.c683395436@nixpkgs.nixlore.dev>
In-Reply-To: <37177@nixpkgs.nixlore.dev>
References: <37177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37177#issuecomment-683395436
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about creating a separate module for this `haskell-modules/lib/flipped.nix`. 

There's certainly a maintenance overhead in maintaining both modules, but being able to do: `fold [dontCheck (addBuildTool perl) markUnbroken] myPackage` might outweigh that burden?

It might even be the case that this flipped module could be generated automatically from `haskell-modules/lib.nix` (or vice versa).
