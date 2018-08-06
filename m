From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Mon, 06 Aug 2018 19:17:23 +0000
Message-ID: <44556.rc208000353@nixpkgs.nixlore.dev>
In-Reply-To: <44556.patch.004e7fb6fd11@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.patch.004e7fb6fd11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208000353
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/certmgr.nix b/nixos/modules/services/security/certmgr.nix
> @@ -0,0 +1,210 @@
> [...]
> +    };
> +
> +    svcManager = mkOption {
> +      default = "systemd";
> +      type = types.enum [ "circus" "command" "dummy" "openrc" "systemd" "sysv" ];
> +      description = ''
> +        The behavior to use when executing actions after fetching certs
> +        See: <link xlink:href="https://github.com/cloudflare/certmgr#certmgryaml" />.

Is this description correct? The linked page says "this specifies the service manager to use for restarting or reloading services."

Also, can this ever be anything other than `systemd`? We are on NixOS after all, which doesn't support anything else.
