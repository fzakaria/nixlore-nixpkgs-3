From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: 1.22.3 -> 1.22.4
Date: Sun, 06 Oct 2019 05:34:23 +0000
Message-ID: <70500.c538713709@nixpkgs.nixlore.dev>
In-Reply-To: <70500@nixpkgs.nixlore.dev>
References: <70500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70500#issuecomment-538713709
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that `texinfo' and `bison' or `byacc' are required only for
building from repository sources (either a checked out working copy,
or a commit snapshot).  They are not required for building from a
stable release tarball
-- README

We could probably get away without the texinfo input, if that's preferred.
Just removing it from the inputs errors about a missing `makeinfo` though, about which `build-aux/missing` has the following to say:

      echo "You should only need it if you modified a '.texi' file, or"
      echo "any other file indirectly affecting the aspect of the manual."
      echo "You might want to install the Texinfo package:"
      echo "<$gnu_software_URL/texinfo/>"
      echo "The spurious makeinfo call might also be the consequence of"
      echo "using a buggy 'make' (AIX, DU, IRIX), in which case you might"
      echo "want to install GNU make:"
      echo "<$gnu_software_URL/make/>"

I don't see why a `.texi` file would have been modified. Considering the fairly small build closure size addition (6.6MB), I will keep texinfo for now.
