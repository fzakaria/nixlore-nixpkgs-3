From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request to package localstack
Date: Sun, 06 Sep 2020 19:20:16 +0000
Message-ID: <50445.c687876012@nixpkgs.nixlore.dev>
In-Reply-To: <50445@nixpkgs.nixlore.dev>
References: <50445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50445#issuecomment-687876012
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing stale label as I've been looking into this more.

A few tricky things about `localstack` that I've discovered in researching this:

1. "localstack"'s code seems quite interwoven with the code for "localstack pro". For instance the main package `localstack` depends on `localstack_ext`, a package that exists on pypi but for which the source is not publicly hosted. You can of course download the tarball from pypi and _read_ the source, though much of it seems to have been minified, but the largest chunk of that package seems to consist of `.py.enc` files - encrypted python files. I guess these get "unlocked" when you pay for "localstack pro". I think it's a bit creepy to have all this mystery code floating about and I'd be hard pressed to call this an "open source" dependency. Maybe we'd be able to just do a `find . -name '*.enc' -delete` in a `postFixup` to avoid installing this on people's machines and this would be fine, I don't know.
2. It appears to depend on a forked `moto`, which they host at https://github.com/whummer/moto and publish as the pypi package `moto-ext` https://pypi.org/project/moto-ext. The problem is that this package still retains the toplevel import name `moto`, and so we wouldn't be able to include this package in `pythonPackages` due to the "no colliding packages" policy. It would would still be possible to keep `localstack` as a regular application, not exposing its internal `moto-ext` outside the derivation.
