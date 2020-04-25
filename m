From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapack: fix darwin library identifiers
Date: Sat, 25 Apr 2020 06:36:57 +0000
Message-ID: <85952.rc414996348@nixpkgs.nixlore.dev>
In-Reply-To: <85952.rc414792572@nixpkgs.nixlore.dev>
References: <85952@nixpkgs.nixlore.dev> <85952.rc414792572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85952#discussion_r414996348
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/alternatives/lapack/default.nix b/pkgs/build-support/alternatives/lapack/default.nix
> @@ -54,10 +54,6 @@ stdenv.mkDerivation {
>  '' + (if stdenv.hostPlatform.parsed.kernel.execFormat.name == "elf" then ''
>    patchelf --set-soname liblapack${canonicalExtension} $out/lib/liblapack${canonicalExtension}
>    patchelf --set-rpath "$(patchelf --print-rpath $out/lib/liblapack${canonicalExtension}):${lapackProvider}/lib" $out/lib/liblapack${canonicalExtension}
> -'' else if stdenv.hostPlatform.isDarwin then ''
> -  install_name_tool -id liblapack${canonicalExtension} \

I have no idea how rpath on a dylib behaves, but I'm not sure that dlopen needs or uses the library identifier.
