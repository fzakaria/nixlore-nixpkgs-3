From: "sh01" <sh01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Charybdis: Read MOTD files from /etc/charybdis. Add option to configure MOTD.
Date: Tue, 09 May 2017 21:50:35 +0000
Message-ID: <25512.rc115611452@nixpkgs.nixlore.dev>
In-Reply-To: <25512.rc115125474@nixpkgs.nixlore.dev>
References: <25512@nixpkgs.nixlore.dev> <25512.rc115125474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25512#discussion_r115611452
X-GitHub-Login: sh01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/charybdis.nix b/nixos/modules/services/networking/charybdis.nix
> @@ -51,46 +51,55 @@ in
>          '';
>        };
>  
> +      motd = mkOption {
> +        type = types.nullOr types.string;

Not intentional, I just copied it from the extant option defs (not being aware of the deprecation; thanks!). "lines" sounds reasonable to me; I've changed it accordingly.
