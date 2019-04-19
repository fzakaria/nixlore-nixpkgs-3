From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rxvt_unicode: allow to specify dependencies for plugins
Date: Fri, 19 Apr 2019 17:22:03 +0000
Message-ID: <59896.rc277041627@nixpkgs.nixlore.dev>
In-Reply-To: <59896.patch.cfc4a7c03bae@nixpkgs.nixlore.dev>
References: <59896@nixpkgs.nixlore.dev> <59896.patch.cfc4a7c03bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59896#discussion_r277041627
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

Have you considered augmenting rather than overriding the search path, to support picking up deps not managed by Nix? Or is that undesirable?
