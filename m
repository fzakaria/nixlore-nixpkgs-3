From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.taffybar: Fix compilation with ghc882
Date: Mon, 02 Mar 2020 07:08:53 +0000
Message-ID: <81436.c593253312@nixpkgs.nixlore.dev>
In-Reply-To: <81436@nixpkgs.nixlore.dev>
References: <81436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81436#issuecomment-593253312
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IvanMalison Ah, I see.

In general, as long as you remove the packages from the `broken-packages` list, next time `hackage-packages.nix` is regenerated, they will be regenerated with the `broken` attribute set to `false`.

You don't necessarily have to worry about this when you send a PR.  (Although I agree it would be nice to be able to check it on your end.)
