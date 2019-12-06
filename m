From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: improve description of community tools
Date: Fri, 06 Dec 2019 19:48:16 +0000
Message-ID: <75074.c562713052@nixpkgs.nixlore.dev>
In-Reply-To: <75074@nixpkgs.nixlore.dev>
References: <75074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75074#issuecomment-562713052
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You _can_ use `poetry2nix` together with packages from nixpkgs but it should not be required other than a very small number of cases, for example missing inputs like `setuptools_scm` and the like.

Other than that poetry's lockfile contains the whole environment, so you shouldn't really need to.

The short answer: You can but it's discouraged and should be discouraged for all other tools too because it's unsafe.
