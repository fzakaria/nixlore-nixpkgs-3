From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Hylafaxplus
Date: Sun, 05 Aug 2018 17:29:33 +0000
Message-ID: <44496.rc207743286@nixpkgs.nixlore.dev>
In-Reply-To: <44496.rc207738709@nixpkgs.nixlore.dev>
References: <44496@nixpkgs.nixlore.dev> <44496.rc207738709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44496#discussion_r207743286
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hylafax/options.nix b/nixos/modules/services/networking/hylafax/options.nix
> @@ -0,0 +1,364 @@
> [...]
> +      example = "00";
> +      description =
> +        ''International prefix for server and all modems.'';
> +    };
> +
> +    package = mkOption {
> +      type = package;
> +      default = pkgs.hylafaxplus;

I thought it would be a good idea to leave room for HylaFAX (not +). I faintly recall that a couple of years ago I had to use the not-plus version as HylaFAX+ did some things that broke my workflows. However, I don't recall the exact reason.

Would it be better to remove this option? I could do that as I currently need the plus-version only, and others might use the overlays-mechanism of nixpkgs.
