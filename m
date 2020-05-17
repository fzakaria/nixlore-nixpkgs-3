From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Sun, 17 May 2020 11:14:15 +0000
Message-ID: <75435.rc426248584@nixpkgs.nixlore.dev>
In-Reply-To: <75435.patch.8c9dc6df6107@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev> <75435.patch.8c9dc6df6107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#discussion_r426248584
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpam-wrapper/default.nix b/pkgs/development/libraries/libpam-wrapper/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake python3 ];
> +
> +  buildInputs = [ openpam ];
> +
> +  cmakeFlags = [
> +    "-DMAN_INSTALL_DIR=$out/share/man/man1"

CMake does not interpolate variables in `-D` flags so it would have to be:

```suggestion
    "-DMAN_INSTALL_DIR=${placeholder "out"}/share/man/man1"
```

But the project uses GNUInstallDirs

https://git.samba.org/?p=pam_wrapper.git;a=blob;f=CMakeLists.txt;h=b453ec361b19ac17dc6f1de6266999d4d4a8cdbe;hb=ab2d90c6def33888db86755e23f3c12d417e187f#l40

so the option would be `CMAKE_INSTALL_MANDIR`, which we already set:

https://github.com/NixOS/nixpkgs/blob/85d6f3bcd9cbcc52c4a307d2ef5116dab4b41641/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L78
