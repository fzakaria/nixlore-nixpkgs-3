From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] idrisPackages: Fix linking to gmp library and cc
Date: Thu, 28 Mar 2019 22:24:52 +0000
Message-ID: <58319.c477793461@nixpkgs.nixlore.dev>
In-Reply-To: <58319@nixpkgs.nixlore.dev>
References: <58319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58319#issuecomment-477793461
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay well that's weird. I tried building `idrisPackages.contrib` locally on my mac, which failed with an error that some Idris typeclass wasn't known (`DecEq` specifically). I am running a very outdated macOS and nix version though, so not sure. @GrahamcOfBorg seems to not have had any problems. Let's try a couple more libraries

@GrahamcOfBorg build idrisPackages.effects idrisPackages.glfw idrisPackages.html idrisPackages.http idrisPackages.idrisscript idrisPackages.pipes idrisPackages.webgl idrisPackages.yaml

And also some of the currently failing ones on Darwin:

@GrahamcOfBorg build idrisPackages.bi idrisPackages.config idrisPackages.electron idrisPackages.eternal idrisPackages.ipkgparser idrisPackages.mhd
