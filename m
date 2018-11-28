From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] piexif: 1.0.13 -> 1.1.2 (and bunch of other packages)
Date: Wed, 28 Nov 2018 07:30:03 +0000
Message-ID: <49409.rc236965916@nixpkgs.nixlore.dev>
In-Reply-To: <49409.rc236851700@nixpkgs.nixlore.dev>
References: <49409@nixpkgs.nixlore.dev> <49409.rc236851700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49409#discussion_r236965916
X-GitHub-Login: jluttine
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

Thanks for the comment! I think I disagree though, if I'm understanding correctly. Please don't hesitate to disagree with me.

First, regarding remotecv itself: In my opinion using version upper bounds "just in case" is a bad practice. Remotecv needs to do a new release every time there's a new release of any of its dependencies it has upper bounded. If every package had that kind of policy, the whole Python ecosystem would be practically broken because of a need of recursive new releases. Of course, if the version is incompatible, then yes, needs an upper bound. Someone has written an issue about this: https://github.com/thumbor/remotecv/issues/15

Second, regarding our packaging: I'm not sure why we should replace the upper bounds written by Remotecv itself with something else instead of removing them. If the package creator has set 1.6 upper bound, why would we put 2.0 instead of just removing it? We have the check phase to make sure it works. If we set our own upper bound, we need to modify this patch whenever pyres or pillow is upgraded on NixOS. We aren't setting our own version upper bounds to any other packages just in case. That would cause recursive modification of package definitions whenever a dependency is upgraded. Or is there some particular reason that with remotecv and pyres/pillow this would be a good practice even if it wouldn't be good in general?
