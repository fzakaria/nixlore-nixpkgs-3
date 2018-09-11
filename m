From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Tue, 11 Sep 2018 18:24:01 +0000
Message-ID: <46534.rc216771995@nixpkgs.nixlore.dev>
In-Reply-To: <46534.patch.ab6bbdd5cd2a@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev> <46534.patch.ab6bbdd5cd2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#discussion_r216771995
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
> @@ -22,16 +20,35 @@ let
> [...]
> -    buildPhase = ''
> -      make mrproper headers_check SHELL=bash
> +    hardeningDisable = lib.optional stdenvNoCC.buildPlatform.isDarwin "format";
> +
> +    makeFlags = [
> +      "SHELL=bash"
> +      # Avoid use of runtime build->host compilers for checks
> +      "cc-version:=9999"

ugh... Another thing to report upstream, but it is probably fine for now.
