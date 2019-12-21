From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: refactor with a wrapper
Date: Sat, 21 Dec 2019 15:08:58 +0000
Message-ID: <75247.rc360653487@nixpkgs.nixlore.dev>
In-Reply-To: <75247.patch.d467c59825b9@nixpkgs.nixlore.dev>
References: <75247@nixpkgs.nixlore.dev> <75247.patch.d467c59825b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75247#discussion_r360653487
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
> @@ -1,41 +1,36 @@
> [...]
> -        type = types.bool;
> -        default = false;
> -        example = "true";
> -        description = ''
> -          Make use of the wrapGAppsHook wrapper to execute sway with
> -          required environment variables for GTK applications.
> +        gtk = mkWrapperFeature false ''
> +	  wrapGAppsHook wrapper to execute sway with required environment

Indentation, again...
