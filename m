From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitlab results in 404 for at least shrinkpath.el when trying to build doom-modeline
Date: Thu, 29 Aug 2019 22:20:23 +0000
Message-ID: <67434.c526383759@nixpkgs.nixlore.dev>
In-Reply-To: <67434@nixpkgs.nixlore.dev>
References: <67434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67434#issuecomment-526383759
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this at all, even on 19.03 with the pinned rev in question:

`$ nix-build tst.nix`
``` nix
let
  pkgs = import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs-channels/archive/58b68770692.tar.gz") {};
  epkgs = pkgs.emacsPackagesNg;
in {
  spS = epkgs.melpaStablePackages.shrink-path;
  sp = epkgs.melpaPackages.shrink-path;
  dmS = epkgs.melpaStablePackages.doom-modeline;
  dm = epkgs.melpaPackages.doom-modeline;
}
```

If you could produce a minimal example like above for reproduction that would be helpful.
