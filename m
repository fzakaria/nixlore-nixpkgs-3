From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Appending text to the version of package to indicate a variation
Date: Tue, 18 Feb 2014 16:49:30 +0000
Message-ID: <1756.c35404843@nixpkgs.nixlore.dev>
In-Reply-To: <1756@nixpkgs.nixlore.dev>
References: <1756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1756#issuecomment-35404843
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This raises a more general question of how we deal with packages providing different feature sets of the same software source.

Comparing this to Ubuntu, different package names mean different features. For example `bacula-server-minimal` and `bacula-server-full`.

Gentoo on the other hand has one package and you can compile/build it with the different USE flags.

Nix handles this well on the language level, since a package is a function. Ad-hoc package management fails to provide easy ways to handle this for the user through. I'd propose we take ubuntu approach until something more sophisticated comes up on nix-env api: name packages with suffixes (in Nix sense this means suffix to package name, not version) to differentiate them on install.

Note: Setting priority flags is very poor UX, every nix newcome seems to fail under that trap. For a proof, take above issue as a user story or texlive questions people are asking.
