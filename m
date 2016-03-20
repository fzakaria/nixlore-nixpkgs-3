From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Expose arguments provided by callPackage on the derivation.
Date: Sun, 20 Mar 2016 12:35:37 +0000
Message-ID: <13890.c198919761@nixpkgs.nixlore.dev>
In-Reply-To: <13890@nixpkgs.nixlore.dev>
References: <13890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13890#issuecomment-198919761
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the idea of NixOS being accessible to people […] is nice, but far off in the future, […]

This is the worst argument I've ever read in a long time.

I guess based on this argumentation we should probably revert the module system, because it makes things way too easy for people who have no idea how the guts of Nix are made.

> it would make much more sense IMO to just write a script that takes the current system config and runs replaceDependencies automatically and switches the config.

The problem of replace dependencies, is that you cannot apply it in a clean way to `nix-env`, `nix-build` and `nix-shell`.  Because then you are faced with the problem for which I have a solution.

Aslo replaceDependencies is a bad solution, because as you keep it around, you have to recall that you are stuck on this one version of the glibc/openssl/bash/… which might be worst as you will replace you newer version of these packages with an old one.

Then having these mutations, managed next to nixpkgs moves us into the world that Nix is trying to avoid, by not having state a-part from what is described with one notation.

The work I am doing in #10851 is to ensure that making security updates as easy as making an update to a package, and cherry-picking the changes to the security branch which would be rebased on top of the latest channel update.  This cherry-picking and rebase mechanism is way easier to mechanize than any other system which implies managing additional state.
