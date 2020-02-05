From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pythonPackages.pyscf: init at 1.7.1
Date: Wed, 05 Feb 2020 16:40:46 +0000
Message-ID: <78872.rc375372372@nixpkgs.nixlore.dev>
In-Reply-To: <78872.patch.a5e4fc6efaed@nixpkgs.nixlore.dev>
References: <78872@nixpkgs.nixlore.dev> <78872.patch.a5e4fc6efaed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78872#discussion_r375372372
X-GitHub-Login: timokau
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

Is that the official way to run the tests? Doesn't a plain `pytest` suffice?
