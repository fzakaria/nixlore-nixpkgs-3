From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tahoe-lafs: clean up inputs
Date: Tue, 09 Apr 2019 21:13:07 +0000
Message-ID: <59231.rc273707218@nixpkgs.nixlore.dev>
In-Reply-To: <59231.patch.d90d5b755d2c@nixpkgs.nixlore.dev>
References: <59231@nixpkgs.nixlore.dev> <59231.patch.d90d5b755d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59231#discussion_r273707218
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/tahoe-lafs/default.nix b/pkgs/tools/networking/p2p/tahoe-lafs/default.nix
> @@ -50,7 +50,7 @@ pythonPackages.buildPythonApplication rec {
>  
>    nativeBuildInputs = with pythonPackages; [ sphinx texinfo ];
>  
> -  buildInputs = with pythonPackages; [ unzip numpy mock ];
> +  buildInputs = with pythonPackages; [ unzip mock wheel ];

`unzip` doesn't seem to be necessary (anymore?), and I'd put `mock` into `checkInputs`.

`numpy` still seems to be used in a separate component:

> - The provisioning/reliability pages were removed from the main client's web
>   interface, and moved into a standalone web-based tool. Use the > ``run.py``
>   script in ``misc/operations_helpers/provisioning/`` to access them.
> - A new "reliability" page was added, with the beginnings of work on a
>  statistical loss model. You can tell this page how many servers you 
>  are using and their independent failure probabilities, and it will 
>  tell you the likelihood that an arbitrary file will survive each  
>  repair period. The "numpy" package must be installed to access this
>  page. A partial paper, written by Shawn Willden, has been added to 
>  docs/proposed/lossmodel.lyx .

Do we ship this component?


`wheel` seems to only be used in `misc/coding_tools/graph-deps.py`, which looks like a script to graph dependencies while developing on tahoe-lafs itself - I guess we don't need it either, at least I could run the tests without it, didn't try to run it myself :-)
