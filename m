From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] deepin updates
Date: Mon, 01 Apr 2019 03:35:36 +0000
Message-ID: <58634.rc270708930@nixpkgs.nixlore.dev>
In-Reply-To: <58634.rc270686666@nixpkgs.nixlore.dev>
References: <58634@nixpkgs.nixlore.dev> <58634.rc270686666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58634#discussion_r270708930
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

Yeah I do see some references
* https://github.com/linuxdeepin/dde-file-manager/blob/4d861c9bafa67015d30487162753de5b669b2e13/dde-file-manager-lib/shutil/fileutils.cpp#L658
* https://github.com/linuxdeepin/dde-file-manager/blob/4d861c9bafa67015d30487162753de5b669b2e13/dde-file-manager-lib/shutil/fileutils.cpp#L658

Probably something for later though.
