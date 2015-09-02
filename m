From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ikiwiki test suite is broken
Date: Wed, 02 Sep 2015 09:47:40 +0000
Message-ID: <9473.c137004083@nixpkgs.nixlore.dev>
In-Reply-To: <9473@nixpkgs.nixlore.dev>
References: <9473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9473#issuecomment-137004083
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is the dependency ikiwiki -> PerlMagick -> imagemagick, and that imagemagick does not depend anymore on ghostscript after @edolstra changes.

So first of all I've committed 873a6ce9a86181335e222e481b6c48ce94bbd48c to enable ghostscript in imagemagickBig, otherwise there was no difference with imagemagick.

Then either:
- ikiwiki needs a PerlMagick with imagemagickBig
- or ikiwiki needs ghostscript explicitly at buildtime and runtime, in which case imagemagick will run ghostscript programs instead of using the library

I'd prefer the first option, but I have no idea what's the proper way of overriding the inputs of PerlMagick.
