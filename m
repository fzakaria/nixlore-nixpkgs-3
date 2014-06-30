From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix nixos-rebuild.sh to depend on Nix
Date: Mon, 30 Jun 2014 08:19:53 +0000
Message-ID: <2888.c47505661@nixpkgs.nixlore.dev>
In-Reply-To: <2888@nixpkgs.nixlore.dev>
References: <2888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2888#issuecomment-47505661
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you did a store upgrade, then you'd get a new version of this shell script too with reference to your new nix.  This is a dependency, this script depends on nix.  By recording this dependency correctly we get the automatic handling that is already so good in the whole nix ecosystem.

The question is similar to: but if bash depends on libc, then how do I use the new libc after a store upgrade?  When you upgrade the store, you will get a fresh libc and a fresh bash too, built with that libc.  The same applies here, the new nixos-rebuild.sh will refer to the new nix.

Currently the situation is just like what NixOS is trying to get rid of: we just choose the nix-env and co. executables randomly from the PATH, if that happens to be a 32-bit nix (on a 64-bit machine), then we downgrade our whole machine to 32-bit on the next reboot, big surprise! :)
