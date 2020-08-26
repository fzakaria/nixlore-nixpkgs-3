From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage: files modified time are lost
Date: Wed, 26 Aug 2020 20:37:49 +0000
Message-ID: <54955.c681110989@nixpkgs.nixlore.dev>
In-Reply-To: <54955@nixpkgs.nixlore.dev>
References: <54955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54955#issuecomment-681110989
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's one option.
My thoughts right now are that this should only apply to the customization layer / `extraCommands`, which is where you get to do things on the root filesystem. Changing the mtime on store paths is a bad idea, because those are expected to be set to 1970 +1s. Some code may rely on that.
This is not much of a limitation, because if you want mtimes in your image you need to do something extra anyway, so you might as well put it in `/opt/something`.
In case the store path being served is part of some package, that's a already a problem that should be solved by configuring or patching the package to work with etags instead. The store hash is suitable as an etag, or for an optimized solution you could hash the individual files to produce the etag.

As to why modified times are not so great, imagine the scenario
 - commit `111` is built with mtime Aug 26 and deployed
 - client loads the site, caches the resources
 - commit `222` is built with mtime Aug 27 and deployed
 - client loads the site, caches the updated resources
 - commit `222` is reverted and deployed. The build from 26 aug is still on the server so deployment was quick, yay!
 - client loads the site, with cached incompatible resources from `222`

So if you really want to take the risk and get a time from somewhere, you might be able to do it outside the container's store with `extraCommands`, at the cost of losing the ability to cache the package. I can't recommend it.
