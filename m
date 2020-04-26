From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-tweak: init at 20.10.0
Date: Sun, 26 Apr 2020 18:22:29 +0000
Message-ID: <85955.rc415369510@nixpkgs.nixlore.dev>
In-Reply-To: <85955.patch.85ce8025883e@nixpkgs.nixlore.dev>
References: <85955@nixpkgs.nixlore.dev> <85955.patch.85ce8025883e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85955#discussion_r415369510
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/mate-tweak/default.nix b/pkgs/desktops/mate/mate-tweak/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +      {} +
> +  '';
> +
> +  postInstall = ''
> +    mv -v $out/${python3Packages.python.sitePackages}/nix/store/*/lib/* $out/lib
> +    mv -v $out/${python3Packages.python.sitePackages}/nix/store/*/share/* $out/share
> +    rm -r $out/${python3Packages.python.sitePackages}/nix
> +  '';

@jtojnar @FRidh Do either of you know how to work around or fix this packaging bug with distutils_extra?
