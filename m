From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add support for burp client/server services
Date: Sun, 04 Nov 2018 18:44:26 +0000
Message-ID: <48762.rc230600214@nixpkgs.nixlore.dev>
In-Reply-To: <48762.patch.8fde142acdb8@nixpkgs.nixlore.dev>
References: <48762@nixpkgs.nixlore.dev> <48762.patch.8fde142acdb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48762#discussion_r230600214
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/burp.nix b/nixos/modules/services/backup/burp.nix
> @@ -0,0 +1,653 @@
> [...]
> +        description = ''
> +          Address of burp server the client should contact
> +        '';
> +      };
> +
> +      cname = mkOption {
> +        type = types.str;
> +        default = "${config.networking.hostName}-nixos";

Why an extra "-nixos" here?
