From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rxvt_unicode: allow to specify dependencies for plugins
Date: Fri, 19 Apr 2019 19:58:03 +0000
Message-ID: <59896.rc277077913@nixpkgs.nixlore.dev>
In-Reply-To: <59896.rc277041627@nixpkgs.nixlore.dev>
References: <59896@nixpkgs.nixlore.dev> <59896.rc277041627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59896#discussion_r277077913
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rxvt_unicode/wrapper.nix b/pkgs/applications/misc/rxvt_unicode/wrapper.nix
> @@ -12,8 +12,10 @@ in symlinkJoin {
>  
>    postBuild = ''
>      wrapProgram $out/bin/urxvt \
> +      --set PERL5LIB "${perlPackages.makePerlPath perlDeps}" \

Something like `--prefix PERL5LIB : ${makePerlPath perlDeps}`.

The various flags understood by `makeWrapper`/`wrapProgram` are documented at https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/make-wrapper.sh#L27.
