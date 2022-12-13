From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request `zulip` (server, not `zulip-desktop`)
Date: Tue, 13 Dec 2022 21:26:46 +0000
Message-ID: <50209.c1349744476@nixpkgs.nixlore.dev>
In-Reply-To: <50209@nixpkgs.nixlore.dev>
References: <50209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50209#issuecomment-1349744476
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > A first-party Flake or overlay would be great, but, I am interested into maintaining a NixOS module in-tree to offer Zulip in stable releases of NixOS.
> 
> Alright, that’s great too. I’m sure we can share significant work!

Definitely :)

> 
> > Now at [jaysonsantos/python-binary-memcached#249](https://github.com/jaysonsantos/python-binary-memcached/issues/249) :).
> 
> The problem is slightly misdiagnosed there. `m2r`, though unmaintained, is still installable. Meanwhile, the python-binary-memcached PyPI tarball is missing the `CHANGELOG.md` that its `setup.py` needs to read.

Indeed, so I just patched all the stuff. `m2r` is broken in nixpkgs in NixOS.

> 
> > Reached the end and stuck on some Poetry build-system stuff for Zulip:
> 
> Yeah, now you’ll start reaching the `subdirectory` problem I mentioned above. Though the `'version': '*'` suggests you’re trying to pull these modules from PyPI? You will need to pull them from Git.

So `poetry2nix` do not understand those when generating the poetry-git-overlay, but I can still "understand" subdirectories by using `sourceRoot` properly, see https://github.com/RaitoBezarius/zulip/blob/main/poetry-git-overlay.nix

Though, `poetry` is not understanding those.

(I am using also a private fork for `poetry2nix` as I had to do some changes which I will upstream soon).
