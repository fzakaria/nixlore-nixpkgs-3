From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Tue, 11 Sep 2018 18:22:56 +0000
Message-ID: <46534.rc216771631@nixpkgs.nixlore.dev>
In-Reply-To: <46534@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#discussion_r216771631
X-GitHub-Login: matthewbauer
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

This might be useful to do in mk-derivation. I don't think separateDebugInfo has ever worked in macOS.
