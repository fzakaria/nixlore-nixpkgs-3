From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding pkgsStatic: a fully static overlay
Date: Tue, 27 Nov 2018 20:08:28 +0000
Message-ID: <48803.rc236827293@nixpkgs.nixlore.dev>
In-Reply-To: <48803.patch.a3a6ad7a01e9@nixpkgs.nixlore.dev>
References: <48803@nixpkgs.nixlore.dev> <48803.patch.a3a6ad7a01e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48803#discussion_r236827293
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -26,19 +26,24 @@ in lib.init bootStages ++ [
>        assert vanillaPackages.stdenv.buildPlatform == localSystem;
>        assert vanillaPackages.stdenv.hostPlatform == localSystem;
>        assert vanillaPackages.stdenv.targetPlatform == localSystem;
> -      vanillaPackages.stdenv.override { targetPlatform = crossSystem; };
> +      vanillaPackages.stdenv.override {
> +        targetPlatform = if crossSystem == null
> +                         then localSystem
> +                         else crossSystem;

I think would be better to in `pkgs/top-level/default.nix` default `crossSystem` to be `localSystem`. Then all these can stay the same.
