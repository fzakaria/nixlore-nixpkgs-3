From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.cherrypy: fix build
Date: Sun, 21 Jul 2019 18:59:03 +0000
Message-ID: <65217.rc305631227@nixpkgs.nixlore.dev>
In-Reply-To: <65217.rc305628595@nixpkgs.nixlore.dev>
References: <65217@nixpkgs.nixlore.dev> <65217.rc305628595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65217#discussion_r305631227
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cheroot/default.nix b/pkgs/development/python-modules/cheroot/default.nix
> @@ -1,39 +1,29 @@
> [...]
> -    substituteInPlace setup.py --replace "use_scm_version=True" "version=\"${version}\"" \
> -  --replace "'setuptools_scm>=1.15.0'," "" \
> -  --replace "'setuptools_scm_git_archive>=1.0'," "" \
> -  '';
> +  checkInputs = [ pytest pytestcov portend backports_unittest-mock pytest-mock pytest-testmon pyopenssl requests trustme requests-unixsocket ];
>  
> +  # Disable doctest plugin because times out
> +  # Deselect test_bind_addr_unix because times out on darwin

IIUC only fails on darwin because [how it setup the unix socket](https://github.com/cherrypy/cheroot/blob/v6.5.5/cheroot/test/test_server.py#L40-L49) (I haven't investigated any further), but builds fine on sandbox NixOS
