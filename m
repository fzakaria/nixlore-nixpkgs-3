From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pythonPackages.pyscf: init at 1.7.1
Date: Tue, 31 Mar 2020 14:48:43 +0000
Message-ID: <78872.rc400974762@nixpkgs.nixlore.dev>
In-Reply-To: <78872.rc375372372@nixpkgs.nixlore.dev>
References: <78872@nixpkgs.nixlore.dev> <78872.rc375372372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78872#discussion_r400974762
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  ];
> +
> +  PYSCF_INC_DIR = lib.string.makeLibraryPath [ libcint libxc ];
> +
> +  pythonImportsCheck = [ "pyscf" ];
> +  checkInputs = [ pytest ];
> +  checkPhase = ''
> +    pytest ./pyscf/tools/test

I ran the tests in Travis CI build. I hadn't realized tests were distributed through the source dirs.
https://github.com/pyscf/pyscf/blob/master/.travis.yml
