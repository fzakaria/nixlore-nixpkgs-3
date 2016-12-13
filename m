From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: remove go version from name
Date: Tue, 13 Dec 2016 15:13:57 +0000
Message-ID: <21111.c266764256@nixpkgs.nixlore.dev>
In-Reply-To: <21111@nixpkgs.nixlore.dev>
References: <21111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21111#issuecomment-266764256
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah same thinking here. Also how did we go from `mkDerivation` to `build<lang>Package`? It would be nice to define a unified taxonomy that clearly indicated what is what.

In my mind there are two broad kind of derivations: those that are designed to be installed using nix-env and the others.

For the first category we care about:
*  `name = "${pname}-${version}";` for easy package discovery and upgrade (maybe with variations for multiple-output derivations)
* having all the meta info in place for package search
* following a subset of the FHS to avoid polluting the merged profile tree too much (we should add a check for this by the way)
* being referenced in the top-level
This first category maps better to the traditional "package" term that we see in other distributions.

For the second category:
* not referenced in the top-level
* that's about it

Libraries sit a bit in between both depending on how they are being used. nixpkgs used to host a lot of libraries intended to be used by the user, like the stackage layers. Nowadays I think we decided to focus on shipping packages and solve the library problems a bit differently, using `<lang>2nix` conversion tools or external library repositories. Having the `<lang>` version in the derivation name is mostly useful for the user and making debugging quicker (in case of version mismatches).
