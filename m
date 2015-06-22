From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] added popcorntime package
Date: Mon, 22 Jun 2015 17:15:22 +0000
Message-ID: <8423.c114185873@nixpkgs.nixlore.dev>
In-Reply-To: <8423@nixpkgs.nixlore.dev>
References: <8423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8423#issuecomment-114185873
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor Ok, that is a bit scary. I don't know how I could've build everything with that previous hash yesterday... and it's only backbone that's changed. I would almost think the original file of bower has changed :(( (something up with fetchbower?). In any case, I've updated the hash.

@offlinehacker It is indeed much more convenient to maintain while things are working fine without hacks. Updating popcorntime will be a bit clumsy at the moment: updating bower.nix, updating node.nix, possibly incorporating additions to their build process. The result is still a big executable with the zip and nw concatenated and `libffmpegsumo.so` sitting alongside the executable. nw.js is mostly just a big static executable.

In terms of customization of the package and possible security concerns it is still preferable to build from source. However at the moment `nw.js` and `libffmpegsumo.so` are already binary blobs and I would imagine customization and security concerns to be a more significant for nw.js than popcorntime itself (only JS/HTML/CSS).

So, personally I also prefer the binary one. Once `libffmpegsumo.so` and `nw.js` are build from source, it would make a bit more sense to build this from source as well. Even in that case I'm a bit hesitant, since most of it is just JS/CSS/HTML.

I've split this branch into a source-based and a binary-based one. The source-based package can be found here: https://github.com/bobvanderlinden/nixpkgs/tree/popcorntime-source
The binary-based package can be found here: https://github.com/bobvanderlinden/nixpkgs/tree/popcorntime-binary
This PR will include whichever of the two is preferred eventually (source atm).
