From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/haskellPackages: add nativeBuildInputs to shell env
Date: Tue, 19 Dec 2017 22:08:02 +0000
Message-ID: <28033.c352901190@nixpkgs.nixlore.dev>
In-Reply-To: <28033@nixpkgs.nixlore.dev>
References: <28033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28033#issuecomment-352901190
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m still using the non-merged patched of this PR locally in my projects, which just works for my use case (local projects with custom ghc & hoogle databases and tools like cabal or ghcid).

I'm solving a related-but-different issue in #32821; I'm trying to get foreign libraries into the environment instead of build tools. I didn't add any new dependencies, I just moved `systemBuildInputs` from `nativeBuildInputs` to `buildInputs`. It's not even correct to have them in `nativeBuildInputs` anyway, because they won't be usable on the build machine if you are cross compiling!
