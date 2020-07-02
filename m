From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Thu, 02 Jul 2020 12:44:07 +0000
Message-ID: <43795.c652983539@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-652983539
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As of `lts-16`, Aura is available on Stackage. Would that mean that the static-haskell-nix build server is producing binaries of it somewhere?

@fosskers Yes, as soon as lts-16 is in nixpkgs and I advance my pinned nixpkgs submodule to that nixpkgs commit, you should be able to get it straight from static-haskell-nix's `haskellPackages` and the CI should build it and put it onto the Cachix too.

I recently could not advance the submodule because some GHC point releases were broken with musl (#85924).
