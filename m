From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel-full: init SQL and CSV support
Date: Fri, 03 Apr 2020 07:27:29 +0000
Message-ID: <77619.rc402786056@nixpkgs.nixlore.dev>
In-Reply-To: <77619.patch.52f46fe1e16e@nixpkgs.nixlore.dev>
References: <77619@nixpkgs.nixlore.dev> <77619.patch.52f46fe1e16e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77619#discussion_r402786056
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/parallel/default.nix b/pkgs/tools/misc/parallel/default.nix
> @@ -12,10 +14,12 @@ stdenv.mkDerivation rec {
> [...]
> +  propagatedbuildInputs = extraPerlPackages;
>  
> -  postInstall = ''
> +  postInstall = with perlPackages; ''
>      wrapProgram $out/bin/parallel \
> -      --prefix PATH : "${stdenv.lib.makeBinPath [ procps perl ]}"
> +      --prefix PATH : "${stdenv.lib.makeBinPath [ procps perl ]}" \
> +      --set PERL5LIB "${perlPackages.makeFullPerlPath extraPerlPackages}"

Since it is just an environment variable added I would make `parallel-full` a wrapper around `parallel` that adds these packages.
