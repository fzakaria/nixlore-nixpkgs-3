From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] piexif: 1.0.13 -> 1.1.2 (and bunch of other packages)
Date: Wed, 28 Nov 2018 12:40:44 +0000
Message-ID: <49409.rc237066709@nixpkgs.nixlore.dev>
In-Reply-To: <49409.rc236851700@nixpkgs.nixlore.dev>
References: <49409@nixpkgs.nixlore.dev> <49409.rc236851700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49409#discussion_r237066709
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/remotecv/install_requires.patch b/pkgs/development/python-modules/remotecv/install_requires.patch
> @@ -0,0 +1,16 @@
> [...]
> +     },
> +
> +     install_requires=[
> +-        "argparse>=1.2.1,<1.3.0",
> +-        "pyres>=1.5,<1.6",
> +-        "Pillow>=4.3.0,<5.2.0",
> ++        "pyres>=1.5",
> ++        "Pillow>=4.3.0",

> First, regarding remotecv itself: In my opinion using version upper bounds "just in case" is a bad practice. Remotecv needs to do a new release every time there's a new release of any of its dependencies it has upper bounded. If every package had that kind of policy, the whole Python ecosystem would be practically broken because of a need of recursive new releases. Of course, if the version is incompatible, then yes, needs an upper bound.

Your argument certainly applies for "minor" upper bounds (e.g. `>=1.2,<1.3`). But I'm talking about disallowing the next major version (e.g. `>=1.2,<2.0`). Major releases are expected to have API incompatibilities (as of SemVer), so I don't see why restricting them is an issue. I absolutely agree with you though that it's bad idea to have upper bounds as used in upstream `remotecv` though, in such a case you're absolutely right, one would have to update the package after each minor (non-breaking) release.

> Second, regarding our packaging: I'm not sure why we should replace the upper bounds written by Remotecv itself with something else instead of removing them. If the package creator has set 1.6 upper bound, why would we put 2.0 instead of just removing it? We have the check phase to make sure it works. If we set our own upper bound, we need to modify this patch whenever pyres or pillow is upgraded on NixOS. We aren't setting our own version upper bounds to any other packages just in case.

I think that restricting `2.0` is the most sensitive variant. Your patch allows e.g. `pyres` 3.0 ATM as well.

Let's say folks don't upgrade `pyres` in the next months and upstream releases 3.0. A bump happens in `nixpkgs` and `remotecv` still builds **although** it's incompatible with `pyres` 3.0 (e.g. since 3.0 support isn't released yet). Now we have a working build, but the result can be broken at runtime due to API changes.

I prefer to actually have breaking packages when doing a major bump (these can be covered easily with `nix-review`) rather than weird runtime failures. Also it's not clear if a simple update of the version constraint is sufficient, you may have to upgrade this package as well to get it working (or maintain two major versions of $package).

I hope that makes my concerns a bit clearer :)
