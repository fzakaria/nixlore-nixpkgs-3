From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msbuild: init at 15.6
Date: Sun, 29 Jul 2018 15:29:16 +0000
Message-ID: <43680.rc205978118@nixpkgs.nixlore.dev>
In-Reply-To: <43680.rc204219667@nixpkgs.nixlore.dev>
References: <43680@nixpkgs.nixlore.dev> <43680.rc204219667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43680#discussion_r205978118
X-GitHub-Login: jirkadanek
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

I think I've encountered the same error also. When compiling a project, the compilation would fail with

      Microsoft.Common.CurrentVersion.targets(3446, 5): [MSB3491] Could not write lines to file "/Debug/ClientLib.csproj.CoreCompileInputs.cache". Could not find a part of the path "/Debug/ClientLib.csproj.CoreCompileInputs.cache".
      Microsoft.Common.CurrentVersion.targets(5101, 5): [MSB3191] Unable to create directory "/Debug/". Access to the path "/Debug/" is denied.

(it attempts to write to the filesystem root, because a prefix is not set correctly).

I resolved the same thing by 1) downloading msbuild and unpacking msbuild, 2) setting it in jetbrains.rider in GUI in Use custom MSBuild version to

    /home/jdanek/Downloads/msbuild/MSBuild.dll

and 3) adding to my .bashrc the following

    export MSBuildExtensionsPath=/home/jdanek/Downloads/msbuild/Extensions
