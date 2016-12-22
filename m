From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE 5 applications are slow
Date: Thu, 22 Dec 2016 21:39:45 +0000
Message-ID: <21345.c268896379@nixpkgs.nixlore.dev>
In-Reply-To: <21345@nixpkgs.nixlore.dev>
References: <21345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21345#issuecomment-268896379
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Notice that you can pass both manually-constructed KDEPackages (like one defined in dolphin.nix) and results of previous kdeWrappers (because of passthru) in that list -- all the targets and paths will be combined, and no symlinks are involved!

I appreciate the time it took to write out this Haskell pseudo-code, but your example won't typecheck: the result of `kdeWrapper` is a `Package` not a `KDEPackage`. `KDEPackage` is not a Nix derivation, but merely an attribute set; it's not something you can install and it's not something you can put in the `paths` list. Now, you can create a `Package` from a `KDEPackage`, but that creates an extra build in the Nix store whose only purpose is to serve as an indirection. 

It's still a good idea to allow `kdeWrapper` to take a list of packages! It's just not a semigroup because it's not associative.
