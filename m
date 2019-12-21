From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: refactor with a wrapper
Date: Sat, 21 Dec 2019 15:07:03 +0000
Message-ID: <75247.rc360653408@nixpkgs.nixlore.dev>
In-Reply-To: <75247.patch.d467c59825b9@nixpkgs.nixlore.dev>
References: <75247@nixpkgs.nixlore.dev> <75247.patch.d467c59825b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75247#discussion_r360653408
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
> @@ -1,41 +1,36 @@
> [...]
> +          inherit default;
> +          example = !default;
> +          description = "Whether to make use of the ${description}";
> +        };
> +      in {
> +        base = mkWrapperFeature true ''
> +	  base wrapper to execute extra session commands and prepend a
> +          dbus-run-session to the sway command.

Oh dear, seems like I've messed up the indentation here... :o (probably tabs vs. spaces due to the default Vim configuration of my test VM)
