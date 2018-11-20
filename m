From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: use buildPackages.xsltProc in case of cross compilation
Date: Tue, 20 Nov 2018 00:11:51 +0000
Message-ID: <50804.rc234828979@nixpkgs.nixlore.dev>
In-Reply-To: <50804.rc234828497@nixpkgs.nixlore.dev>
References: <50804@nixpkgs.nixlore.dev> <50804.rc234828497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50804#discussion_r234828979
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
> @@ -57,7 +58,7 @@ stdenv.mkDerivation rec {
>  
>    postInstall = ''
>      cd "$out/etc/fonts"
> -    "${libxslt.bin}/bin/xsltproc" --stringparam fontDirectories "${dejavu_fonts.minimal}" \
> +    "${if (stdenv.hostPlatform != stdenv.buildPlatform) then buildPackages.libxslt.bin else libxslt.bin}/bin/xsltproc" --stringparam fontDirectories "${dejavu_fonts.minimal}" \

buildPackages work fine when not cross compiling. ```pkgs = buildPackages = buildPackages.buildPackages``` in this case.

I would recommend putting libxslt.bin in nativeBuildInputs to avoid this logic though.
