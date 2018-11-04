From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Small refactoring in coqPackages
Date: Sun, 04 Nov 2018 17:05:49 +0000
Message-ID: <49456.rc230596826@nixpkgs.nixlore.dev>
In-Reply-To: <49456.rc230562605@nixpkgs.nixlore.dev>
References: <49456@nixpkgs.nixlore.dev> <49456.rc230562605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49456#discussion_r230596826
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -54,7 +54,8 @@ in rec {
>  
>    mkCoqPackages = coq:
>      let self = mkCoqPackages' self coq; in
> -    filterCoqPackages coq self;
> +    if coq.doNotFilter or false then self

Ah I did not know about the syntax, will use ;-)
Regarding `doFilter = false` vs `doNotFilter = true`, it seems that the implicit convention in nixpkgs (https://nixos.org/nixpkgs/manual/#sec-stdenv-phases) is that when something is off by default, it is enabled with `doStuff = true` but when something is on by default, it is disabled `dontStuff = true`. Thus, it suggests to use `dontFilter` here.
