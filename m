From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Thu, 20 Aug 2020 12:10:48 +0000
Message-ID: <49413.rc473922139@nixpkgs.nixlore.dev>
In-Reply-To: <49413.patch.36c16fa7e310@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.patch.36c16fa7e310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r473922139
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/epgstation/default.nix b/nixos/modules/services/video/epgstation/default.nix
> @@ -0,0 +1,297 @@
> [...]
> +      password = mkOption {
> +        type = with types; nullOr str;
> +        default = null;
> +        example = "password";
> +        description = ''
> +          Basic auth password for EPGStation.
> +
> +          Warning: This is implemented to store the plain text in the nix store.

Should mention the `passwordFile` alternative and that the nix store is world-readable. Also, is this option actually used? It seems like the init script only uses `passwordFile`.
