From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/isync: init
Date: Fri, 09 Aug 2019 03:37:34 +0000
Message-ID: <58088.rc312319201@nixpkgs.nixlore.dev>
In-Reply-To: <58088.patch.4e25ace5b1a2@nixpkgs.nixlore.dev>
References: <58088@nixpkgs.nixlore.dev> <58088.patch.4e25ace5b1a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58088#discussion_r312319201
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/isync.nix b/nixos/modules/services/mail/isync.nix
> @@ -0,0 +1,72 @@
> [...]
> +      description = "isync timer";
> +      timerConfig               = {
> +        Unit = "isync.service";
> +        OnCalendar = cfg.onCalendar;
> +        # start immediately after computer is started:
> +        Persistent = "true";
> +      };
> +    } // optionalAttrs cfg.enable { wantedBy = [ "default.target" ]; };

Use `wantedBy = mkIf cfg.enable [ "default.target" ];` instead.
