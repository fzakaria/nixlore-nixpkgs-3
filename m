From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] userborn: 1.0.1 -> 1.1.0
Date: Tue, 29 Dec 2026 17:40:02 +0000
Message-ID: <608279.rc5089049333@nixpkgs.nixlore.dev>
In-Reply-To: <608279.rc5088964882@nixpkgs.nixlore.dev>
References: <608279@nixpkgs.nixlore.dev> <608279.rc5088964882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608279#discussion_r5089049333
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -12,6 +12,15 @@ let
> [...]
> +      min = config.security.loginDefs.settings.UID_MIN;
> +      max = config.security.loginDefs.settings.UID_MAX;
> +    };
> +    normalGidRange = {
> +      min = config.security.loginDefs.settings.GID_MIN;
> +      max = config.security.loginDefs.settings.GID_MAX;
> +    };
> +

I think this is more likely due to https://github.com/NixOS/nixpkgs/pull/591255. I'll see whether we can do anything to improve this.
