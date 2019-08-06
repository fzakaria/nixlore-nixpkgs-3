From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve sequoia package expression
Date: Tue, 06 Aug 2019 16:49:49 +0000
Message-ID: <65724.c518752415@nixpkgs.nixlore.dev>
In-Reply-To: <65724@nixpkgs.nixlore.dev>
References: <65724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724#issuecomment-518752415
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First of all, it doesn't seem to be performing the tests anymore with the checkPhase nullified - it jumps from the buildPhase to the installPhase right away.

Have you tried `doCheck = true;`?
Because the phase is nulled it's going to behave how it does by default, which is that `checkPhase` is disabled. In `buildRustPackage` it's default enabled.

> Secondly, not surprisingly, installFlags contains (can be tested even in a nix-shell) $PYTHONPATH literally, meaning again a placeholder should be used. However, even with that, it fails to find the setuptools module during the installPhase. Note that I've added pythonPackages.setuptools to the checkInputs as @jonringer has suggested and $PYTHONPATH contains it (according to a nix-shell test). I've checked the value of $installFlags inside a nix-shell and it's:

Then don't use `installFlags`? It's still unneeded to manually override phases, how about exporting the correct variables in `preInstall`?

##### Note all of this information available in the `stdenv` section of the nixpkgs manual should be helpful to you
