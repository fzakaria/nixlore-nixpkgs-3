From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librespot: init a 0.1.1
Date: Sat, 23 May 2020 13:52:40 +0000
Message-ID: <86105.rc429548072@nixpkgs.nixlore.dev>
In-Reply-To: <86105.patch.031a1e6c8aa2@nixpkgs.nixlore.dev>
References: <86105@nixpkgs.nixlore.dev> <86105.patch.031a1e6c8aa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86105#discussion_r429548072
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/librespot.nix b/nixos/modules/services/audio/librespot.nix
> @@ -0,0 +1,220 @@
> [...]
> +        description = "Username to sign in with";
> +      };
> +
> +      password = mkOption {
> +        type = nullOr str;
> +        default = null;
> +        description = "Password to sign in with";
> +      };

secrets should not be specified as a string, because they would end up in the nix-store. better to have them be read from a path.
