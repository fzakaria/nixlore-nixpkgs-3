From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Sat, 17 Dec 2016 23:23:07 +0000
Message-ID: <21243.c267793532@nixpkgs.nixlore.dev>
In-Reply-To: <21243@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#issuecomment-267793532
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314, @cstrahan:

The `security-updates` branch is using the fixed function a first time within the fix-point for base packages, and then as a standalone function for patching packages, and as a guide for another fix-point for propagating the patches.

The `makeExtensibleWithCustomName` function create a new attribute which let you inject phases in the pipeline of fixed function.  If we wanted to carry the `security-updates` mechanism for the `pkgs.overridePackages`, then we would have to add special cases for this function, which I consider to be more painful than useful.

By adding the `overlays` list of extra phases, you can easily combine orthogonal extensions of Nixpkgs, which surpass the `pkgs.overridePackages` which only take one extra phase. Moreover, the  `pkgs.overridePackages` function can easily be emulated as demonstrated in https://github.com/NixOS/nixpkgs/pull/20927#issuecomment-267474647

Thus, I see no need to keep the `pkgs.overridePackages` function.
