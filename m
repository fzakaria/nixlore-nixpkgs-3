From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msbuild: init at 15.6
Date: Sat, 21 Jul 2018 19:37:58 +0000
Message-ID: <43680.rc204219667@nixpkgs.nixlore.dev>
In-Reply-To: <43680.patch.e97256adbf4d@nixpkgs.nixlore.dev>
References: <43680@nixpkgs.nixlore.dev> <43680.patch.e97256adbf4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43680#discussion_r204219667
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mono/generic-cmake.nix b/pkgs/development/compilers/mono/generic-cmake.nix
> @@ -76,6 +76,10 @@ stdenv.mkDerivation rec {
>    # [1] https://github.com/mono/mono/blob/master/scripts/gmcs.in
>    + ''
>      ln -s $out/bin/mcs $out/bin/gmcs
> +  ''
> +  # Make MSBuild stop complaining
> +  + ''
> +    cp $out/lib/mono/xbuild/14.0/Microsoft.Common.props $out/lib/mono/xbuild/15.0/Microsoft.Common.props

Was this an error or a warning? If it was just a warning i think it’s best to not mess with this stuff.
