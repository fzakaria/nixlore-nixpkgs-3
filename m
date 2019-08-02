From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve sequoia package expression
Date: Fri, 02 Aug 2019 13:02:02 +0000
Message-ID: <65724.c517691639@nixpkgs.nixlore.dev>
In-Reply-To: <65724@nixpkgs.nixlore.dev>
References: <65724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724#issuecomment-517691639
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer:

> Not sure if your checkPhase will run correctly with all these dependencies being python dependencies.

I've tested the build with `nix-build -A sequoia`. Did you test the python module build with `nix-build -A python3Packages.sequoia`?

As @FRidh has mentioned in his comment [here](https://github.com/NixOS/nixpkgs/pull/65724#discussion_r309729143) I read the examples and now I think `python3Packages.sequoia` builds fine. I've just tested that it starts up right and that `openssl-sys` is compiled fine but I haven't waited for it to finish all of the build because it takes around 3 hours on my computer. I'm pretty sure there shouldn't be any problems now with the right use of `toPythonModule`.

@worldofpeace:
> I think if you null the phases this could work as expected. see the fractal expression since it also does this and uses rustPlatform.buildRustPackage.

Are you referring to @jonringer's comment on the `checkPhase`? I wrote these dependencies after reading upstream's `setup.py`. I think in `make check` it really needs those dependencies so I'm not sure exactly what do you mean.

BTW thanks for all the comments :)
