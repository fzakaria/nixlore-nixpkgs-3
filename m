From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Wed, 05 Feb 2020 14:04:40 +0000
Message-ID: <79115.rc375272799@nixpkgs.nixlore.dev>
In-Reply-To: <79115.patch.94b2596540cd@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev> <79115.patch.94b2596540cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#discussion_r375272799
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -355,10 +296,9 @@ stdenv.mkDerivation (rec {
>    '';
>  
>    passthru = {
> -    inherit version updateScript;
> +    inherit updateScript;
> +    version = ffversion;

I am tempted to propose changing `ffversion` back to `version`. I was never really happy about that change but it made sense when we shared the expression with other browser flavors. Opinions?
