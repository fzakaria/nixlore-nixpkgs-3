From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 14 Jan 2017 00:50:20 +0000
Message-ID: <21268.rc96101434@nixpkgs.nixlore.dev>
In-Reply-To: <21268.r16678743@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.r16678743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r96101434
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/custom/default.nix b/pkgs/stdenv/custom/default.nix
> @@ -15,7 +15,10 @@ in bootStages ++ [
>  
>    # Additional stage, built using custom stdenv
>    (vanillaPackages: {
> -    inherit system platform crossSystem config;
> +    buildPlatform = localSystem;
> +    hostPlatform = localSystem;
> +    targetPlatform = localSystem;

Hmm, is this right? Previously we passed in `crossSystem` here...
