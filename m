From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Tue, 11 Sep 2018 19:58:06 +0000
Message-ID: <46534.rc216801534@nixpkgs.nixlore.dev>
In-Reply-To: <46534.rc216771631@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev> <46534.rc216771631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#discussion_r216801534
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
> @@ -96,7 +94,8 @@ callPackage ./common.nix { inherit stdenv; } {
>        mv $bin/bin/getconf_ $bin/bin/getconf
>      '';
>  
> -    separateDebugInfo = true;
> +    # Hack to get around eval issue.
> +    separateDebugInfo = !stdenv.isDarwin;

Yeah if we remove the assert in `mkDerivation` and instead make it part of `meta.broken` or something, that would give us the required laziness.
