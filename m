From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] piexif: 1.0.13 -> 1.1.2 (and bunch of other packages)
Date: Wed, 28 Nov 2018 13:03:40 +0000
Message-ID: <49409.rc237074209@nixpkgs.nixlore.dev>
In-Reply-To: <49409.rc236851700@nixpkgs.nixlore.dev>
References: <49409@nixpkgs.nixlore.dev> <49409.rc236851700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49409#discussion_r237074209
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

I see your concern but I still slightly disagree: I think unit tests should check if it'll work runtime or not. Working build should thus mean working runtime compatibility with the dependencies. If unit tests don't capture runtime failures in case of dependency incompatibility, I think it's a problem in the unit tests. So, if `remotecv` builds and checks fine, then it should work runtime with the given dependencies. And this is all done automatically in nixpkgs, thus I don't see any reason to add this kind of manual restrictions unless there are some particular concerns on some package dependencies or the upstream package has explicitly made those upper bounds for some good reason.

`nox-review` will also build recursively and run check phases this so I don't see the problem with that either.. Is your concern that the unit test coverage on `remotecv` is bad and we should thus protect these particular dependency upgrades? For which other packages should we add this kind of upper bound restrictions too? But I can add that change if wanted, no problem, I just don't think it's good practice as far as I understand.
