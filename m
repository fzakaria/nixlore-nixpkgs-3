From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernel: fix cross compilation
Date: Sat, 13 Jan 2018 23:28:07 +0000
Message-ID: <33813.rc161383777@nixpkgs.nixlore.dev>
In-Reply-To: <33813.patch.7bb3a044be38@nixpkgs.nixlore.dev>
References: <33813@nixpkgs.nixlore.dev> <33813.patch.7bb3a044be38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33813#discussion_r161383777
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -58,37 +58,29 @@ let
> [...]
> +    kernelBaseConfig = hostPlatform.platform.kernelBaseConfig;
> +    kernelTarget = hostPlatform.platform.kernelTarget;
> +    autoModules = hostPlatform.platform.kernelAutoModules;
> +    preferBuiltin = hostPlatform.platform.kernelPreferBuiltin or false;
> +    arch = hostPlatform.platform.kernelArch;
> +
> +    # TODO(@Ericson2314): No null next hash break
> +    ignoreConfigErrors = if stdenv.hostPlatform == stdenv.buildPlatform then null else true;

What does "No null next hash break" mean?

Also, I just discovered this breaks builds with config errors, because `ignoreConfigErrors` does not get defined when not cross compiling and the scripts assume it is defined.
```
Use of uninitialized value $ENV{"ignoreConfigErrors"} in string ne at /nix/store/2dajr95g51fajq0jgi3jr4xmacjp3pj0-generate-config.pl line 141.
```
