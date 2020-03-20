From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Fri, 20 Mar 2020 22:05:58 +0000
Message-ID: <76653.c601930285@nixpkgs.nixlore.dev>
In-Reply-To: <76653@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#issuecomment-601930285
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, no. Under a normal cabal install, Agda relies on being able to lazily check the primitive files after installation (when the user needs them). In nixpkgs, we have a custom post-install phase that does this up-front (see `"Agda"` in `pkgs/development/haskell-modules/hackage-packages.nix`).

Indeed, this should be a separate issue, which can be dealt with independently. But I wanted to give some warning in case anyone wanted to try the new version and found it to be really slow.
