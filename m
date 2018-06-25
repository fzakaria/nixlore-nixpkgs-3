From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Even more android fixes
Date: Mon, 25 Jun 2018 15:33:35 +0000
Message-ID: <42412.rc197841401@nixpkgs.nixlore.dev>
In-Reply-To: <42412.patch.31eac6fd0088@nixpkgs.nixlore.dev>
References: <42412@nixpkgs.nixlore.dev> <42412.patch.31eac6fd0088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42412#discussion_r197841401
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
> @@ -83,5 +83,6 @@ import ./. (builtins.removeAttrs args [ "system" "platform" ] // {
>    inherit config overlays crossSystem;
>    # Fallback: Assume we are building packages on the current (build, in GNU
>    # Autotools parlance) system.
> -  localSystem = { system = builtins.currentSystem; } // localSystem;
> +  localSystem = (if args ? localSystem then {}
> +                 else { system = builtins.currentSystem; }) // localSystem;

Ah, nice catch.
