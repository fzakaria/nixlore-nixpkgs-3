From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add radeontop: monitor utilization of AMD Radeon GPUs
Date: Wed, 07 Jan 2015 06:52:47 +0000
Message-ID: <5540.c68985544@nixpkgs.nixlore.dev>
In-Reply-To: <5540@nixpkgs.nixlore.dev>
References: <5540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5540#issuecomment-68985544
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nckx: Well, I'm quite the newbie myself so don't worry about fixing my messes :-)

Just a quick comment on your package. I think `makeFlagsArray` is not intended for use as a package attribute, rather it should be defined in shell code. From [the manual](http://nixos.org/nixpkgs/manual/): "Note that shell arrays cannot be passed through environment variables, so you cannot set makeFlagsArray in a derivation attribute (because those are passed through environment variables): you have to define them in shell code."

> Would it be all right if I used the git checkout from my patch? It fixes a real, if rare, bug.

I think that should be perfectly OK.

In general, though, I think it is best to use a tagged version and add necessary bug fixes as patch files. I couldn't find any "official" word on this topic, though. Is the fix of the bug you mention limited to a single git commit?

> I'd add a Description as well. I'm not sure how long they should be (I just copied mine from the home page), but I'd like to at least mention the root access bit. Might keep someone, somewhere from installing it for no reason.

Good point and I think the `longDescription` of your package is of a good length and contains useful information.

> Do you mind if I add myself as a maintainer? More eyes & all that, but I've no idea what the etiquette is here :-)

I have no problems with that. I haven't been able to determine any particular etiquette about this but I think it's basically just to ask the current maintainer whether it is OK to add yourself.

> (I do realise I'll then be re-writing most of your patch. Sorry about that.)

If my code is replaced by something better then I'm never sorry to see it gone :-)
