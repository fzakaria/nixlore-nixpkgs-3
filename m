From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pythonPackages.pyscf: init at 1.7.1
Date: Tue, 11 Feb 2020 16:16:29 +0000
Message-ID: <78872.rc377740299@nixpkgs.nixlore.dev>
In-Reply-To: <78872.rc375372372@nixpkgs.nixlore.dev>
References: <78872@nixpkgs.nixlore.dev> <78872.rc375372372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78872#discussion_r377740299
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

Sort of? I just looked into this, and it appears to have a lot of individual unittests, but my pytest always hangs on collecting the tests for some reason. Not able to easily trace where it's hanging.

It also has an extensive suite of examples, but most seem to be unguarded scripts (no ``if __name__ == "__main__"``), and not in a standard test-runner format.

Will update when I find out more.
