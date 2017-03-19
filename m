From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.libnacl: init at 1.5.0
Date: Sun, 19 Mar 2017 09:52:54 +0000
Message-ID: <24020.rc106802399@nixpkgs.nixlore.dev>
In-Reply-To: <24020.rc106789732@nixpkgs.nixlore.dev>
References: <24020@nixpkgs.nixlore.dev> <24020.rc106789732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24020#discussion_r106802399
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13867,6 +13867,30 @@ in {
> [...]
> +    };
> +
> +    propagatedBuildInputs = with self; [ pkgs.libsodium ];
> +
> +    patchPhase = ''
> +      substituteInPlace "./libnacl/__init__.py" --replace "ctypes.cdll.LoadLibrary('libsodium.so')" "ctypes.cdll.LoadLibrary('${pkgs.libsodium}/lib/libsodium.so')"
> +    '';
> +    #doCheck = false;

It seems they are not found, there is no error but it says `Ran 0 tests in 0.000s`. Any tip on how to proceed?
