From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] deepin updates
Date: Sun, 31 Mar 2019 21:52:20 +0000
Message-ID: <58634.rc270686666@nixpkgs.nixlore.dev>
In-Reply-To: <58634.patch.7853a9a6ac9c@nixpkgs.nixlore.dev>
References: <58634@nixpkgs.nixlore.dev> <58634.patch.7853a9a6ac9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58634#discussion_r270686666
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/deepin-terminal/default.nix b/pkgs/desktops/deepin/deepin-terminal/default.nix
> @@ -52,12 +54,20 @@ stdenv.mkDerivation rec {
> [...]
> +  cmakeFlags = [
> +    "-DTEST_BUILD=OFF"
> +    "-DUSE_VENDOR_LIB=OFF"
> +    "-DVERSION=${version}"
> +  ];
> +
> +  postInstall = ''
> +    ln -s deepin-terminal "$out"/bin/x-terminal-emulator

I think that's a debian packaging thing that we don't need to have symlinked here.
(though please tell if otherwise)
