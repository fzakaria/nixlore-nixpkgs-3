From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider building unfreeRedistributable Packages
Date: Sun, 15 Dec 2024 18:32:47 +0000
Message-ID: <83884.c2543993007@nixpkgs.nixlore.dev>
In-Reply-To: <83884@nixpkgs.nixlore.dev>
References: <83884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83884#issuecomment-2543993007
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I just opened a RFC at https://github.com/NixOS/rfcs/pull/185 .

For the CUDA-specific part of things, it is orthogonal to the new RFC: if its license is not actually redistributable, then it should be fixed in the nixpkgs expressions, and RFC 185 can still land for all other software.

Also FWIW, according to https://github.com/NixOS/nixpkgs/issues/83433 we have already received cease-and-desists to remove non-redistributable software. We just complied and everything went fine. EDIT: the proper link is here: https://github.com/NixOS/nixpkgs/issues/83884#issuecomment-968111544

People can make mistake by tagging unfree stuff as unfreeRedistributable, but they can also make the same mistake by tagging these things as free anyway.

So let's keep the discussion on the RFC (and probably here too) focused on redistributing redistributable software.

The question of whether CUDA is actually redistributable or not should probably be left to some other issue with the proper title. And similarly for all other licenses that people would feel should not be redistributed by hydra: we should just mark them as `redistributable = false`, instead of adding a new curated list of licenses.
