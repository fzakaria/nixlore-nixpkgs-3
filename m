From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cut-the-crap: init at 1.0.0
Date: Thu, 16 Apr 2020 12:04:00 +0000
Message-ID: <75794.c614610171@nixpkgs.nixlore.dev>
In-Reply-To: <75794@nixpkgs.nixlore.dev>
References: <75794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75794#issuecomment-614610171
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion Yeah, I definitely sympathize!

A (very short) explanation is that Haskell packages are updated from Hackage automatically on a daily basis in this file:

https://github.com/NixOS/nixpkgs/blob/16477d764f375ef7b81acbfd13189299ff67f233/pkgs/development/haskell-modules/hackage-packages.nix

The packages in the stackage resolver are specified here:

https://github.com/NixOS/nixpkgs/blob/16477d764f375ef7b81acbfd13189299ff67f233/pkgs/development/haskell-modules/configuration-hackage2nix.yaml#L45-L80

This list is updated once a week or so by peti.  I believe he does it semi-automatically.

That file also has a bunch of other settings for special things to do when updating packages from Hackage.
