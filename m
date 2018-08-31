From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msbuild: init at 15.6
Date: Fri, 31 Aug 2018 12:55:35 +0000
Message-ID: <43680.rc214344008@nixpkgs.nixlore.dev>
In-Reply-To: <43680.rc204219667@nixpkgs.nixlore.dev>
References: <43680@nixpkgs.nixlore.dev> <43680.rc204219667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43680#discussion_r214344008
X-GitHub-Login: leo60228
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

Update on this: I cannot recall, but I *believe* (knowing me probably not) the upstream Mono maintainers told me to apply this. I completely forgot about this until yesterday, though, you might have to check.
