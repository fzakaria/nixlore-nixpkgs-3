From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freedesktop modules: init
Date: Sat, 18 Aug 2018 18:30:54 +0000
Message-ID: <45058.rc211082878@nixpkgs.nixlore.dev>
In-Reply-To: <45058.patch.854ebed7893b@nixpkgs.nixlore.dev>
References: <45058@nixpkgs.nixlore.dev> <45058.patch.854ebed7893b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45058#discussion_r211082878
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -81,6 +81,12 @@ in
>          description = "List of additional package outputs to be symlinked into <filename>/run/current-system/sw</filename>.";
>        };
> 
> +      extraSetup = mkOption {
> +        type = types.lines;
> +        default = [ ];

Nit: I think using an empty string as the default value is strictly more correct.
