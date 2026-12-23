From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages.dotnet_{10..11}.vmr: use system libraries
Date: Wed, 23 Dec 2026 21:13:57 +0000
Message-ID: <603906.rc5038687029@nixpkgs.nixlore.dev>
In-Reply-To: <603906.rc4989505810@nixpkgs.nixlore.dev>
References: <603906@nixpkgs.nixlore.dev> <603906.rc4989505810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603906#discussion_r5038687029
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

I ended up dropping this whole change because it isn't necessary when the targets are configured correctly.
