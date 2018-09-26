From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove dead code from stdenv check-meta license logic
Date: Wed, 26 Sep 2018 05:18:45 +0000
Message-ID: <47230.rc220428920@nixpkgs.nixlore.dev>
In-Reply-To: <47230.rc219705575@nixpkgs.nixlore.dev>
References: <47230@nixpkgs.nixlore.dev> <47230.rc219705575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47230#discussion_r220428920
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -42,8 +42,7 @@ let
>    allowUnsupportedSystem = config.allowUnsupportedSystem or false
>      || builtins.getEnv "NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM" == "1";
>  
> -  isUnfree = licenses: lib.lists.any (l:
> -    !l.free or true || l == "unfree" || l == "unfree-redistributable") licenses;
> +  isUnfree = licenses: lib.lists.any (l: !l.free or true) licenses;

We can just flat up require they not be mere strings elsewhere too
