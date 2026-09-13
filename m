From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canon-cups-ufr2: fix runtime crashes
Date: Sun, 13 Sep 2026 19:39:15 +0000
Message-ID: <562609.rc4000656715@nixpkgs.nixlore.dev>
In-Reply-To: <562609.patch.3a7152ed697e@nixpkgs.nixlore.dev>
References: <562609@nixpkgs.nixlore.dev> <562609.patch.3a7152ed697e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562609#discussion_r4000656715
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260913193915.viTs8-brBX_h6WUZpVa_FJAm5avCUErSOxrxAei-BdE@z>

> diff --git a/pkgs/by-name/ca/canon-cups-ufr2/package.nix b/pkgs/by-name/ca/canon-cups-ufr2/package.nix
> @@ -101,117 +102,202 @@ let
> [...]
> +          --set NIX_REDIRECTS /usr/share/cnpkbidir=$out/share/cnpkbidir
>  
> -    (
> -      cd $out/bin
> -      patchelf --set-interpreter "$(cat ${ld64})" --set-rpath "${lib.makeLibraryPath buildInputs}:${lib.getLib stdenv.cc.cc}/lib:${stdenv.cc.libc}/lib" cnsetuputil2 cnpdfdrv
> -      patchelf --set-interpreter "$(cat ${ld64})" --set-rpath "${lib.makeLibraryPath buildInputs}:${lib.getLib stdenv.cc.cc}/lib:${stdenv.cc.libc}/lib:$out/lib" cnpkbidir cnrsdrvufr2 cnpkmoduleufr2r cnjbigufr2
>  
> -      wrapProgram $out/bin/cnrsdrvufr2 \

Why did you remove the wrapping of cnrsdrvufr2?
