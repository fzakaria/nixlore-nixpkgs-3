From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: use buildPackages.xsltProc in case of cross compilation
Date: Tue, 20 Nov 2018 00:09:11 +0000
Message-ID: <50804.rc234828497@nixpkgs.nixlore.dev>
In-Reply-To: <50804.patch.e73316b69b6d@nixpkgs.nixlore.dev>
References: <50804@nixpkgs.nixlore.dev> <50804.patch.e73316b69b6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50804#discussion_r234828497
X-GitHub-Login: Mic92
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

Should `buildPackages.libxslt.bin` not always return the correct binary?
cc @matthewbauer
