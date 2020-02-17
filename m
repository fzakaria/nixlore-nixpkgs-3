From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-pam: init at 1.8.4
Date: Mon, 17 Feb 2020 03:18:38 +0000
Message-ID: <79274.rc379970863@nixpkgs.nixlore.dev>
In-Reply-To: <79274.patch.7e80206e7690@nixpkgs.nixlore.dev>
References: <79274@nixpkgs.nixlore.dev> <79274.patch.7e80206e7690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79274#discussion_r379970863
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-pam/default.nix b/pkgs/development/python-modules/python-pam/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  # ctypes.util.find_library does not work on Nix
> +  patchPhase = ''
> +    substituteInPlace pam.py --replace 'find_library("pam")' '"${pam.out}/lib/libpam${stdenv.hostPlatform.extensions.sharedLibrary}"'
> +  '';
> +  
> +  # there is no test code for this module
> +  doCheck = false;
> +

in lieu of tests, please at least do
```suggestion
  pythonImportsCheck = [ "pam" ];
```
