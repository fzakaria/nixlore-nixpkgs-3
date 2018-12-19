From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Mobile updates
Date: Wed, 19 Dec 2018 10:12:55 +0000
Message-ID: <50596.rc242859086@nixpkgs.nixlore.dev>
In-Reply-To: <50596.rc242794331@nixpkgs.nixlore.dev>
References: <50596@nixpkgs.nixlore.dev> <50596.rc242794331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50596#discussion_r242859086
X-GitHub-Login: svanderburg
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

Yes, symlinking does not work for the executables in Android NDK 18b. The executables we refer to are bash scripts that load executable from relative locations and have the expectation that they are loaded from the Android NDK directory. If we use symlinks, then it will look relative to the path of the symlinks, breaking the executable because these paths are invalid.
