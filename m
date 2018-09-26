From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkl: init at 2019.0.117
Date: Wed, 26 Sep 2018 19:03:16 +0000
Message-ID: <47182.c424833128@nixpkgs.nixlore.dev>
In-Reply-To: <47182@nixpkgs.nixlore.dev>
References: <47182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47182#issuecomment-424833128
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's >800M download after all, and the "build" operations are really trivial. It makes no sense to put it in the binary cache.

I don't know which is better, but there is a benefit of having it in the binary cache in saving user's disk space: if they build it themselves, they'll store both the source archives and the unpacked content.

Cache efficiency can be improved by moving the extracted content into a fixed output derivation (e.g. by replacing `fetchurl` with `fetchzip` with a custom `postFetch` script, as is common in [fonts](https://github.com/NixOS/nixpkgs/blob/18.03/pkgs/data/fonts/baekmuk-ttf/default.nix)) and symlinking the content into the final `openmp`-dependent derivation.
