From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Mobile updates
Date: Wed, 19 Dec 2018 05:24:02 +0000
Message-ID: <50596.rc242794331@nixpkgs.nixlore.dev>
In-Reply-To: <50596.patch.7a5a370c2574@nixpkgs.nixlore.dev>
References: <50596@nixpkgs.nixlore.dev> <50596.patch.7a5a370c2574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50596#discussion_r242794331
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
> @@ -54,8 +56,15 @@ rec {
>        mkdir -p $out/bin
>        for prog in ${ndkBinDir}/${targetInfo.triple}-*; do
>          prog_suffix=$(basename $prog | sed 's/${targetInfo.triple}-//')
> -        ln -s $prog $out/bin/${stdenv.targetPlatform.config}-$prog_suffix
> +        cat > $out/bin/${stdenv.targetPlatform.config}-$prog_suffix <<EOF

Any particular reason you switched from a here-doc?
