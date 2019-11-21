From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys-withGui: New wrapper derivation with GUI runtime dependencies
Date: Thu, 21 Nov 2019 10:25:19 +0000
Message-ID: <73856.c557020068@nixpkgs.nixlore.dev>
In-Reply-To: <73856@nixpkgs.nixlore.dev>
References: <73856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73856#issuecomment-557020068
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started off by extending the existing derivation with an `enableGui` parameter but the edit-compile-run loop was too slow for me to debug when it builds the Yosys C++ code each time and then e.g. complains about a missing icon.

I suppose we could adopt that interface on `default.nix` and still have the separate wrapper derivation, i.e. refactor the current code to squeeze both derivations into `default.nix`, would that be an improvement? (Guessing not if the only "user" of the GUI package is all-packages.nix?)

I don't want to spend a lot of time on this right now because this is the first time I've tried running the "show" command and I haven't actually found it useful yet :)

> btw, you pinged a different Emily, but ofborg sorted it out anyway :)

I pinged the names in the maintainer metadata from default.nix but I suppose that's a different namespace :)
