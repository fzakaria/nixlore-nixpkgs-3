From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Charybdis: Read MOTD files from /etc/charybdis. Add option to configure MOTD.
Date: Sat, 06 May 2017 17:51:43 +0000
Message-ID: <25512.rc115125474@nixpkgs.nixlore.dev>
In-Reply-To: <25512.patch.eea751ba7d82@nixpkgs.nixlore.dev>
References: <25512@nixpkgs.nixlore.dev> <25512.patch.eea751ba7d82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25512#discussion_r115125474
X-GitHub-Login: joachifm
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

`types.string` is deprecated, is using it intentional? Usually, `types.str` or `types.lines` are better choices, depending on what kind of merge semantics you want.
