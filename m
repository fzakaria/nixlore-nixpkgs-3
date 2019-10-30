From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.pandoc-emphasize-code: mark as not broken
Date: Wed, 30 Oct 2019 10:06:28 +0000
Message-ID: <72200.c547826499@nixpkgs.nixlore.dev>
In-Reply-To: <72200@nixpkgs.nixlore.dev>
References: <72200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72200#issuecomment-547826499
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout,

> When marking Haskell packages as unbroken on 19.09, it is okay to directly modify `pkgs/development/haskell-modules/hackage-packages.nix`, right?

Yes, there are no automatic update processes taking place on the release branches, so editing `hackage-packages.nix` seems fine as long as the changes are also made in the appropriate config files so that a manual re-generation of the file won't lose those changes.
