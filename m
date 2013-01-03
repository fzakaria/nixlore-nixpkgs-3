From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python build time dependencies should not be included in the sys.path at run time
Date: Thu, 03 Jan 2013 23:05:03 +0000
Message-ID: <210.c11865145@nixpkgs.nixlore.dev>
In-Reply-To: <210@nixpkgs.nixlore.dev>
References: <210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210#issuecomment-11865145
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the current setup python package buildInputs could either be libraries used for compilation of c modules e.g. lxml or, as in this case python modules which are required for running the tests during build time.

To keep the python modules used for testing out of the installed module we could remove out the line:
createBuildInputsPth build-inputs "$buildInputStrings"

https://github.com/NixOS/nixpkgs/blob/6278dabe5ddd6c24bb8e2c9a34c5634c9e7a9b86/pkgs/development/python-modules/generic/default.nix#L104

I have a feeling that we included this line because we thought modules required for running tests should be handled separately from buildInputs, but decided not to tackle this issue straight away. Does that sound right @chaoflow? It doesn't seem very useful to me personally to be able to run tests on installed modules. Perhaps the recent support for multiple outputs could help tidy this up.

At any rate, it doesn't bother me if this line stays or gos.
