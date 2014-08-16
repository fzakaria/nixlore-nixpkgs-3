From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: jailbreak = true; on haskore doesn't work
Date: Sat, 16 Aug 2014 15:52:24 +0000
Message-ID: <3621.c52396751@nixpkgs.nixlore.dev>
In-Reply-To: <3621@nixpkgs.nixlore.dev>
References: <3621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3621#issuecomment-52396751
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu, this kind of patch can be added directly to the expression -- it doesn't have to go through cabal2nix --, because we want the patch to disappear after next Haskore update (which, I presume, is going to fix that issue).

The jailbreak-cabal tool -- which is what's being run when jailbreak is set to true -- doesn't touch version specs in Flags because these constraints influence what kind of flag set will be chosen for the build. Removing the constraints would usually break them build in ways that are hard to predict. This situation requires a human being to make the choice, I'm afraid.
