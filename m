From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tahoe-lafs: clean up inputs
Date: Wed, 10 Apr 2019 14:00:55 +0000
Message-ID: <59231.rc273975746@nixpkgs.nixlore.dev>
In-Reply-To: <59231.rc273707218@nixpkgs.nixlore.dev>
References: <59231@nixpkgs.nixlore.dev> <59231.rc273707218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59231#discussion_r273975746
X-GitHub-Login: dotlambda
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

These three dependencies should be moved to `nativeBuildInputs`, `propagatedBuildInputs`, or `checkInputs`. See e.g. https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters.
