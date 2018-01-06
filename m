From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: add NixOS module
Date: Sat, 06 Jan 2018 23:39:35 +0000
Message-ID: <33523.rc160037489@nixpkgs.nixlore.dev>
In-Reply-To: <33523.rc160031277@nixpkgs.nixlore.dev>
References: <33523@nixpkgs.nixlore.dev> <33523.rc160031277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33523#discussion_r160037489
X-GitHub-Login: lukateras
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

`tmux` doesn't work here. Also, I'm not happy about this workaround, and I don't think that it should be a part of public API.
