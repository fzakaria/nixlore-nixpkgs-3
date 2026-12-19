From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages.dotnet_{10..11}.vmr: use system libraries
Date: Sat, 19 Dec 2026 19:10:57 +0000
Message-ID: <603906.rc4989505810@nixpkgs.nixlore.dev>
In-Reply-To: <603906.patch.778a8246db9a@nixpkgs.nixlore.dev>
References: <603906@nixpkgs.nixlore.dev> <603906.patch.778a8246db9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603906#discussion_r4989505810
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219191057.XUl8K6zz5K1g4DFpn1LmIt8VFFZqroHmqTHtXnlWI2g@z>

> diff --git a/pkgs/development/compilers/dotnet/patch-nupkgs.nix b/pkgs/development/compilers/dotnet/patch-nupkgs.nix
> @@ -44,23 +44,35 @@ writeShellScriptBin "patch-nupkgs" (
> [...]
> +    cd "$1"
> +    for x in */*; do
>        # .nupkg.metadata is written last, so we know the packages is complete
>        [[ -d "$x" ]] && [[ -f "$x"/.nupkg.metadata ]] \
>          && [[ ! -f "$x"/.nix-patched ]] || continue
> +      while true; do
> +        mkdir -- "$x"/.nix-patching && break || sleep 0.1
> +      done

If `patchelf` fails, we leave `.nix-patching` behind and subsequent builds wait forever. Can we clean up the lock on exit?
