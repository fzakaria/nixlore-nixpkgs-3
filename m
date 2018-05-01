From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gams: init at 25.02
Date: Tue, 01 May 2018 08:57:52 +0000
Message-ID: <39603.rc185188493@nixpkgs.nixlore.dev>
In-Reply-To: <39603.patch.9668a66948cf@nixpkgs.nixlore.dev>
References: <39603@nixpkgs.nixlore.dev> <39603.patch.9668a66948cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39603#discussion_r185188493
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gams/default.nix b/pkgs/tools/misc/gams/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +        ln -s $out/libjoatdclib64.so $out/bin/libjoatdclib64.so
> +        ln -s $out/libgmdcclib64.so $out/bin/libgmdcclib64.so
> +        ln -s $out/libgdxdclib64.so $out/bin/libgdxdclib64.so
> +        ''
> +        (concatMapStringsSep "\n" (prog: "ln -s $out/${prog} $out/bin/${prog}") binaries)
> +      ];
> +
> +  postFixup = with lib; concatMapStringsSep "\n" (prog: "patchelf --set-interpreter \"$(cat $NIX_CC/nix-support/dynamic-linker)\" $out/${prog}") binaries;

You can check if adding autoPatchelfHook makes this code unnecessarily.  example: ea5787ad5291ee1c131326cb9c9fec03d359edff
