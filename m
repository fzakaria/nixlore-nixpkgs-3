From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Emacs packages
Date: Wed, 16 Dec 2015 12:52:41 +0000
Message-ID: <11750.c165096263@nixpkgs.nixlore.dev>
In-Reply-To: <11750@nixpkgs.nixlore.dev>
References: <11750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11750#issuecomment-165096263
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does one to override `emacs` with this?

`emacsPackagesNg.override { emacs = ...; }`

> You override package sets with each other, but wouldn't it make sense to allow the access to all the sets?

I'm not sure about this; Emacs won't allow multiple versions of a package in the same environment, i.e. we need to have a single, coherent set of dependencies for all Emacs packages (per Emacs version, anyway).

> I mean, it seems to me that we should move `elpaPackages`, `melpaStablePackages` and `melpaPackages` into a kind of `emacsPackagesNgGen` so that they get their `emacs` from it

This statement confuses me; the reason I merged all the sets into one was so they would have a single, coherent set of dependencies, including `emacs`.
