From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freedesktop modules: init
Date: Wed, 15 Aug 2018 18:29:18 +0000
Message-ID: <45058.rc210364227@nixpkgs.nixlore.dev>
In-Reply-To: <45058.patch.854ebed7893b@nixpkgs.nixlore.dev>
References: <45058@nixpkgs.nixlore.dev> <45058.patch.854ebed7893b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45058#discussion_r210364227
X-GitHub-Login: jtojnar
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
> +        description = "Shell fragments to be run after the system environment has been created. This should only be used for things that need to modify the internals of the environment, e.g. generating MIME caches.";

Maybe mention something about the `$out` thing.
