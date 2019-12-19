From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] powerd: init at 1.0.0
Date: Thu, 19 Dec 2019 14:19:07 +0000
Message-ID: <75706.rc359881895@nixpkgs.nixlore.dev>
In-Reply-To: <75706.patch.46670f43f799@nixpkgs.nixlore.dev>
References: <75706@nixpkgs.nixlore.dev> <75706.patch.46670f43f799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75706#discussion_r359881895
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

Hm, I don't like how this is root by default. How about this:
- The module sets `--exec-command` to be `echo TRIGGER > /run/powerd/triggerfile`
- In parallel to that a script that executes `execCommand` every time that file is written to
- This script can then run as root or whatever, while powerd can run with `DynamicUser = true` without any privileges. This way we know that only `execCommand` can be run as root
- This doesn't change the module interface at all, but is more secure
