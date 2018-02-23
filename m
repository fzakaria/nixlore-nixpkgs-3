From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: add NixOS module
Date: Fri, 23 Feb 2018 02:31:24 +0000
Message-ID: <33523.rc170152379@nixpkgs.nixlore.dev>
In-Reply-To: <33523.rc160031277@nixpkgs.nixlore.dev>
References: <33523@nixpkgs.nixlore.dev> <33523.rc160031277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33523#discussion_r170152379
X-GitHub-Login: fpletz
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

I think screen is fine for now given the use case for this module. Not sure if you can attach to a running screen or tmux session without some hackery anyway. ;)
