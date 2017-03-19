From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.libnacl: init at 1.5.0
Date: Sun, 19 Mar 2017 09:52:13 +0000
Message-ID: <24020.rc106802381@nixpkgs.nixlore.dev>
In-Reply-To: <24020.rc106789717@nixpkgs.nixlore.dev>
References: <24020@nixpkgs.nixlore.dev> <24020.rc106789717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24020#discussion_r106802381
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13867,6 +13867,30 @@ in {
> [...]
> +    src = pkgs.fetchurl {
> +      url = "https://pypi.python.org/packages/b8/59/62b7f0952da7ce6d677c8cc78ef62defe48c99bdf5822ca407b5a5c7008f/libnacl-1.5.0.tar.gz";
> +      sha256 = "1ph042x0cfysj16mmjif40pxn505rg5c9n94s972dgc0mfgvrwhs";
> +    };
> +
> +    propagatedBuildInputs = with self; [ pkgs.libsodium ];
> +
> +    patchPhase = ''

Done, it will be included in next push.
