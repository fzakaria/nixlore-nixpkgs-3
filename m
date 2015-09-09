From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Wed, 09 Sep 2015 09:24:34 +0000
Message-ID: <287.c138852350@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-138852350
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build my bachelor's thesis using this (with a fairly big amount of packages and "external" `pkgs.biber`), `xelatex` even correctly found and used an OTF font from another package (`lm-math`). Thank you again very much for all this work!

To keep track of broken/improvable things we've discovered so far:
1. Fix `luatex` (I'm looking into this a little, no luck so far)
2. Integrate `biber`? (very low-prio, it works as it is)
3. Make `xetex` work without specifying `dehyph-exptl` and `hyphen-ancientgreek` (is there other way than simply make it dependent on them?)

IMHO after fixing `luatex` we can merge this (and even deprecate the old `texLive`!), all other things seem to work nicely. Actually for me it's already fully usable, as I'm using `xetex`.

EDIT: `latexmk` also works nicely now.
