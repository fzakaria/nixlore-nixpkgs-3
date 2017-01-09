From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Best practice for packaging a Pharo application?
Date: Mon, 09 Jan 2017 09:21:56 +0000
Message-ID: <21715.c271239370@nixpkgs.nixlore.dev>
In-Reply-To: <21715@nixpkgs.nixlore.dev>
References: <21715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21715#issuecomment-271239370
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @lukego,


> 1.  Build the image outside the Nix ecosystem (Pharo seems to use Bintray?) and import with fetchurl.

I've never seen any use of Bintray and I don't even know what that is. I recommend this approach as it means the process is fully reproducible on the nix side: nix will always have exactly the same store path for a given hash. You can use https://ci.inria.fr/pharo-contribution/ to build your images.

> 2.    Get a close ancestor of the image I want (e.g. Moose-6.0) with fetchurl and then use Nix to add my own packages from source.

This is feasible but the nix store path for a given hash will not be fixed. The nix ecosystem tries hard to have binary-reproducible builds: it means that for a given hash, nix will try to always output the same store path. Pharo doesn't guarantee that and several users building the same derivation will get different store paths.

> 3.    Get a basic image (e.g. Pharo-5.0) and add all relevant packages from the Pharo universe.

This is probably a lot of work and will suffer from the same problem as 2.

> Relatedly: I wrote a little Nix expression for downloading a Pharo image and running code. I am a little confused that it seems to take 20 seconds to run a trivial expression. Could be due to e.g. special startup code that the image runs the first time on a new machine?

there is an option you can pass to `pharo-nox` on the command line to tell it to avoid loading user preferences. I don't see any other reason why it is so slow. Ask the mailing list.
