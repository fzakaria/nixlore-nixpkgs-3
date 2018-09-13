From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Thu, 13 Sep 2018 20:04:31 +0000
Message-ID: <46534.rc217515989@nixpkgs.nixlore.dev>
In-Reply-To: <46534.rc217515856@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev> <46534.rc217515856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#discussion_r217515989
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
> @@ -22,16 +20,35 @@ let
> [...]
> +    # Skip clean on darwin, case-sensitivity issues.
> +    buildPhase = lib.optionalString (!stdenvNoCC.buildPlatform.isDarwin) ''
> +      make mrproper $makeFlags
> +    '' + ''
> +      make headers_install $makeFlags
> +    '';
> +
> +    # doCheck = !stdenvNoCC.buildPlatform.isDarwin;

~~I pulled out in https://github.com/NixOS/nixpkgs/pull/46574, let's review there?~~
