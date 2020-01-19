From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] llvm: remove 3.5, 3.8 and 4
Date: Sun, 19 Jan 2020 10:07:48 +0000
Message-ID: <77989.rc368281652@nixpkgs.nixlore.dev>
In-Reply-To: <77989.patch.4fa34c2283c8@nixpkgs.nixlore.dev>
References: <77989@nixpkgs.nixlore.dev> <77989.patch.4fa34c2283c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77989#discussion_r368281652
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -282,19 +282,20 @@ self: super: builtins.intersectAttrs super {
> [...]
> +  #      preConfigure = ''
> +  #        sed -i llvm-general.cabal \
> +  #            -e 's,extra-libraries: stdc++,extra-libraries: c++,'
> +  #      '';
> +  #      configureFlags = (drv.configureFlags or []) ++ ["--extra-include-dirs=${pkgs.libcxx}/include/c++/v1"];
> +  #      librarySystemDepends = [ pkgs.libcxx ] ++ drv.librarySystemDepends or [];
> +  #    }
> +  #  );

Please don't comment this out. Rather, please remove the code snippet altogether.
