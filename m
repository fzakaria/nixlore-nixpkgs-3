From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycoin: init at 0.90.20200322
Date: Mon, 27 Apr 2020 21:17:43 +0000
Message-ID: <85994.rc416155286@nixpkgs.nixlore.dev>
In-Reply-To: <85994.patch.059344c99f6f@nixpkgs.nixlore.dev>
References: <85994@nixpkgs.nixlore.dev> <85994.patch.059344c99f6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85994#discussion_r416155286
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycoin/default.nix b/pkgs/development/python-modules/pycoin/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace ./pycoin/cmds/tx.py --replace '"gpg"' '"${gnupg}/bin/gpg"'
> +  '';
> +
> +  checkInputs = [ pytestCheckHook ];
> +
> +  dontUseSetuptoolsCheck = true;

Thanks for putting this in, forgot about this line.
