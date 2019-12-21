From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] powerd: init at 1.0.0
Date: Sat, 21 Dec 2019 15:44:55 +0000
Message-ID: <75706.rc360655036@nixpkgs.nixlore.dev>
In-Reply-To: <75706.rc359881895@nixpkgs.nixlore.dev>
References: <75706@nixpkgs.nixlore.dev> <75706.rc359881895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75706#discussion_r360655036
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/powerd.nix b/nixos/modules/services/hardware/powerd.nix
> @@ -0,0 +1,80 @@
> [...]
> +            --check-interval ${toString cfg.checkInterval} \
> +            --warn-on-level ${toString cfg.warnOnLevel} \
> +            --warn-message "${cfg.warnMessage}" \
> +            --exec-on-level ${toString cfg.execOnLevel} \
> +            --exec-command "${cfg.execCommand}"
> +      '';
> +      serviceConfig = {
> +        User = cfg.user;

NixOS *does* support user systemd services with `systemd.user.services`. Want to use that instead? Can also always be done later still if needed
