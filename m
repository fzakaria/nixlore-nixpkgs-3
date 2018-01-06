From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: add NixOS module
Date: Sat, 06 Jan 2018 18:01:03 +0000
Message-ID: <33523.rc160031277@nixpkgs.nixlore.dev>
In-Reply-To: <33523.patch.ab2f4eb7b3fe@nixpkgs.nixlore.dev>
References: <33523@nixpkgs.nixlore.dev> <33523.patch.ab2f4eb7b3fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33523#discussion_r160031277
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/weechat.nix b/nixos/modules/services/misc/weechat.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +    systemd.services.weechat = {
> +      environment.WEECHAT_HOME = cfg.root;
> +      serviceConfig = {
> +        User = "weechat";
> +        Group = "weechat";
> +      };
> +      script = "exec ${pkgs.screen}/bin/screen -D -m ${pkgs.weechat}/bin/weechat";

The use of `screen` is probably opinionated as is the usage of `tmux`. I personally prefer `tmux`.

Do you think adding an option (defaulted to `screen`) would be sensible?
