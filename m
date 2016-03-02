From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add support for *.dmg archives on OS X
Date: Wed, 02 Mar 2016 10:36:27 +0000
Message-ID: <12969.c191177429@nixpkgs.nixlore.dev>
In-Reply-To: <12969@nixpkgs.nixlore.dev>
References: <12969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12969#issuecomment-191177429
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing this out.

Some thoughts on this: User experience is important for nix and nix adoption. User experience means that we do what the user expects. To do what the user expects the `_tryUnpackDmg` shell hook needs to be able to unpack any `.dmg` a user can unpack via the apple finder. This means adding a dependency to e.g. `libarchive`, but this dependency doesn't belong to `xpwn` which provides `libdmg-hsfplus`.

So either we don't add an dependency to e.g. `libarchive`, thus the UX suffers because the hook will not unpack all `.dmg`s out of the box, or we build a new package, e.g. called `undmg` which depends on `xpwn` and e.g. `libarchive` which then is able to unpack any `.dmg`.

I suggest creating a new shell script called `undmg` which tries to decompress and unpack the `dmg` file just like the apple finder, putting it on github and then creating a new nix package with a shell hook for this. Any thoughts on this? Or do you see a simpler or better way to get a great out of the box experience?
