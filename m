From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-tweak: init at 20.10.0
Date: Sun, 26 Apr 2020 18:27:31 +0000
Message-ID: <85955.rc415370494@nixpkgs.nixlore.dev>
In-Reply-To: <85955.rc415369510@nixpkgs.nixlore.dev>
References: <85955@nixpkgs.nixlore.dev> <85955.rc415369510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85955#discussion_r415370494
X-GitHub-Login: jtojnar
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

If the data_files are relative paths, they will be installed relative prefix, not site packages.
