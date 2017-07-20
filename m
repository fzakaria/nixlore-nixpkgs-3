From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exhibitor: init at 3.4.9
Date: Thu, 20 Jul 2017 05:59:29 +0000
Message-ID: <27508.rc128430807@nixpkgs.nixlore.dev>
In-Reply-To: <27508.patch.4b42fc4b8a96@nixpkgs.nixlore.dev>
References: <27508@nixpkgs.nixlore.dev> <27508.patch.4b42fc4b8a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27508#discussion_r128430807
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/exhibitor.nix b/nixos/modules/services/misc/exhibitor.nix
> @@ -0,0 +1,361 @@
> [...]
> +        default = 8080;
> +        description = ''
> +          The port for exhibitor to listen on and communicate with other exhibitors.
> +        '';
> +      };
> +      baseDir = mkOption {
> +        type = types.str;
> +        default = "/var/exhibitor";

What directory does upstream prefer? Ideally this should be the same directory in nixos.
