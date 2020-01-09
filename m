From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.measurement: now python3 only
Date: Thu, 09 Jan 2020 03:53:12 +0000
Message-ID: <73122.rc364549480@nixpkgs.nixlore.dev>
In-Reply-To: <73122.rc364117186@nixpkgs.nixlore.dev>
References: <73122@nixpkgs.nixlore.dev> <73122.rc364117186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73122#discussion_r364549480
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/measurement/default.nix b/pkgs/development/python-modules/measurement/default.nix
> @@ -1,15 +1,26 @@
> [...]
>  
> -  propagatedBuildInputs = [ pbr six sympy ];
> +  postPatch = ''
> +    sed -i 's|use_scm_version=True|version="${version}"|' setup.py
> +  '';
> +
> +  checkInputs = [ pytest pytestrunner ];
> +  nativeBuildInputs = [ sphinx setuptools_scm ];

Release 3.0 says "Update Sphinx build process"
https://github.com/coddingtonbear/python-measurement/releases

And removing it from the build inputs causes a failure, because the build script looks for it:
https://github.com/coddingtonbear/python-measurement/blob/master/setup.cfg#L29

I'm not sure we actually meaningfully use it, though, so perhaps we could patch it out of the dependencies?
